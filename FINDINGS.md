# FINDINGS — FMP_Doctors port

4D 21.2 LTS（tool4d / full 4D GUI）での移植で詰まった点と、再利用できる知見です。
コマンド例は `dev/run4d.sh` / `dev/check.sh` / `dev/capture.sh` に落とし込み済みです。

## 1. tool4d / 4D の起動まわり

- **tool4d は pty がないと `open()` でブロックする**。`script -q /dev/null tool4d …` で必ず疑似端末を噛ませる。
- **残骸プロセスがプロジェクトをロックする**。前回の timeout/kill で tool4d が残ると、次の起動が無言で待つ。`run4d.sh` は起動前に `pkill -9 -f "tool4d.*<project>"` する。
- **ORDA は dataless では動かない**。`--dataless` だと `ds.*` が Null で
  `[-10716] Object or Collection Expected` になる。`--data <file> --create-data` で
  実データファイルを作るのが確実。
- **catalog の意味エラーは無言ハングになりやすい**。フィールド UUID の重複・
  `field_ref` の指し間違いがあると、tool4d が出力なしで RC124（timeout）まで行く。
  `xmllint --dtdvalid` は構造しか見ないので、UUID 規則（`F<table><fieldId>`）と
  リレーション参照の実在確認を別途行うと早い。

## 2. JSON / ORDA の値の扱い

- **`JSON Parse` は ISO 日付文字列を Date に変換する**（`Value type` = 4）。
  `Date($text)` に通す前に `Value type($v)=Is date` を別 `If` で判定すると安全。
  （`Else if` で繋いだ分岐が tool4d 21.2 で期待どおり取られないケースを確認。）
- **空文字列は ORDA の Text フィールドで Null になる**。`String(Null)` は `"null"`
  という文字列を返すので、ラベル連結は `NzText`（`Value type`/`Null` 判定）を通す。
  今回は `Departments` の全項目空レコードで `code+" "+name` が `[15]` になった。
- **`Position(find; string)` は「探す文字列」が第 1 引数**。`Position($haystack;$filter)`
  と書くと常に 0 になり、検索が全滅する（`Doctors_applySearch` で実際に FAIL）。

## 3. ORDA / フォーム

- **リレーションの選択はエンティティにキャッシュされる**。join を INSERT した直後に
  `$doctor.doctorSpecialties.length` を読んでも古い件数が返ることがある。
  `DoctorDetail_refresh` の先頭で `ds.Doctors.get($doctor.ID)` に取り直すと安定する。
- **`Form.kind=Null` は `Form.kind=""` と一致しない**。マスタ画面の On Load で
  `If (Form.kind="")` だけだと初期化が走らず、`Masters_apply` の `Else`（Departments）
  に落ちて専門医/学会マスタに診療科データが出た。`(Form.kind=Null) || (Form.kind="")`
  で判定する。
- **`Choose` は今回の用途では使わなかった**。真偽値や Variant を混ぜるより
  `If` でラベルを組み立てる方が読みやすく、`[15]` の温床を避けられる。

## 4. レイアウト検証

- `form_layout_calc.py --live` は**フォーカスリングを含む可視矩形**で重なりを見る。
  宣言座標で数 px 空けても可視矩形では重なる。入力欄は左右に約 5px、ボタンも同様に
  広がるので、ラベル（幅 110）と入力（x=150）だと 1px だけ横方向に重なって FAIL する。
  今回は入力を x=160 / 上へ 6px ずらして解消した。
- `form_audit.py` のリストボックス列幅は **`width - 15px`（スクロールバー分）** が上限。
  学会マスタは 4 列（番号・学会名・URL・ふりがな）を 560px に収めるため列幅を詰めた。
  URL は一覧では見切れるが、編集ペインに全文があるので許容した。

## 5. スクリーンショット / OCR

- フォーム描画と `FORM SCREENSHOT` は **full 4D（GUI）必須**。tool4d/headless では
  撮れない。`dialog_screenshot_with_data` → `goto_page_then_screenshot` →
  `screenshot_and_accept` の 3 段チェーンを使う（`dev/capture.sh`）。
- 撮影後は Vision OCR（`/tmp/ocr.swift` を `swiftc` でビルド）で主要ラベルを確認すると、
  「画像は撮れたが束縛が効いていない」類を検出できる。今回もマスタ画面の
  データクラス取り違え（診療科データが出る）を OCR で発見した。

## 6. その他

- FileMaker の `年齢` は保存テキストだったが、4D では `birthDate` から算出する
  `ageText` に変更（原典の値と一致することを test_all で確認）。
- `会員.外部キー_会員診療科` は「会員診療科の 1 行」へのポインタだったが、
  4D では `Doctors.primaryDepartmentID` に `Departments.ID` を直接保持した。
