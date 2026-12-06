# Port mapping — FileMaker 0101「医師名簿」→ 4D 21.2 LTS

原典（Claris jpapps app0101、`extracted/医師名簿.fmp12`）の構造と、この 4D
プロジェクトの対応表です。フィールド名・スクリプト名は原典の表記を参考にしつつ、
4D では ORDA の命名に合わせて英小文字へ寄せています。

## テーブル

| FileMaker | 4D データクラス | 主な列 | 備考 |
| --- | --- | --- | --- |
| `会員` | `Doctors` | `ID`, `fmId`, `name`, `nameKana`, `birthDate`, `gender`, `licenseNumber`, `licenseDate`, `jmaMemberId`, `facility`, `phone`, `postalCode`, `address`, `email`, `note`, `primaryDepartmentID` | `fmId` に元の UUID。`年齢` は計算属性 `ageText`、代表診療科は `primaryDepartment` リレーション |
| `診療科マスタ` | `Departments` | `ID`, `fmId`, `code`, `name`, `nameKana` | 原典に全項目空の 1 行あり（未参照）。件数を合わせるため残している |
| `専門医マスタ` | `Specialties` | `ID`, `fmId`, `areaType`, `baseArea`, `name`, `nameKana` | `領域区分` は 基本/サブ |
| `学会マスタ` | `Societies` | `ID`, `fmId`, `societyNumber`, `name`, `url`, `nameKana` | `c_URL` は `url` として保持 |
| `会員診療科` | `DoctorDepartments` | `ID`, `fmId`, `doctorID`, `departmentID`, `note` | `Doctors.doctorDepartments` / `Departments.doctorDepartments` |
| `会員専門医` | `DoctorSpecialties` | `ID`, `fmId`, `doctorID`, `specialtyID`, `acquiredOn`, `note` | 取得年月日は Date |
| `会員学会` | `DoctorSocieties` | `ID`, `fmId`, `doctorID`, `societyID`, `memberNumber`, `note` | 会員番号は Text |
| `systemDefault` | `Settings` | `ID`, `fmId`, `systemTitle`, `updateLog`, `logo` | `システムタイトル` を保持。ロゴはコンテナで復元不可 |
| `gSystem` | なし | — | グローバルフィールドは `Settings` 実体＋フォームデータに置換 |
| `blank` | なし | — | 空テーブルは移植対象外 |

### リレーション（ORDA）

| FileMaker の関係 | 4D リレーション |
| --- | --- |
| `会員診療科.外部キー_会員 → 会員.主キー` | `DoctorDepartments.doctor → Doctors.doctorDepartments` |
| `会員診療科.外部キー_診療科 → 診療科マスタ.主キー` | `DoctorDepartments.department → Departments.doctorDepartments` |
| `会員専門医.外部キー_会員 / 外部キー_専門医` | `DoctorSpecialties.doctor/specialty → …` |
| `会員学会.外部キー_会員 / 外部キー_学会` | `DoctorSocieties.doctor/society → …` |
| `会員.外部キー_会員診療科 → 会員診療科.主キー` | `Doctors.primaryDepartment → Departments.primaryDoctors`（代表診療科を直接 `primaryDepartmentID` に保持） |

## フィールド対応

| FileMaker | 4D | 変換 |
| --- | --- | --- |
| `主キー` | `ID` + `fmId` | 連番 PK と元 UUID の provenance を分離 |
| `氏名` / `氏名カナ` | `name` / `nameKana` | 全角スペースは原典どおり保持 |
| `生年月日` / `医籍登録年月日` / `取得年月日` | `birthDate` / `licenseDate` / `acquiredOn` | Date。`Resources/sampleData.json` は ISO 文字列で、`JSON Parse` が Date に変換 |
| `年齢` | `DoctorsEntity.ageText` | 生年月日から現在日付で算出（原典は保存テキスト） |
| `外部キー_会員診療科` | `primaryDepartmentID` | 中間テーブル行ではなく `Departments.ID` を直接保持 |
| `c_診療科名` | `DoctorDepartmentsEntity.departmentLabel` | `code + " " + name` を Null 安全に連結 |
| `c_領域名` | `DoctorSpecialtiesEntity.specialtyLabel` | `領域区分 + 基本領域? + 領域名` |
| `c_学会名` | `DoctorSocietiesEntity.societyLabel` | `学会番号 + " " + 学会名` |
| `システムタイトル` / `cUpdateLog` | `Settings.systemTitle` / `Settings.updateLog` | 更新ログは `Settings_save` が追記 |
| `システムロゴ` / `cSystemLogoData` | `Settings.logo`（Text） | コンテナ画像は復元できないため設定画面で明示 |

## レイアウト → フォーム

| FileMaker レイアウト/画面 | 4D フォーム | サイズ |
| --- | --- | --- |
| 起動/メニュー（医師名簿管理・医師情報・各マスタ） | `Menu` | 460 × 640 |
| 医師情報（一覧） | `Doctors` | 980 × 620 |
| 医師詳細（基本情報／診療科・備考／専門医・学会／学会） | `DoctorDetail` | 約 1100 × 540（タブ 4 ページ） |
| 診療科マスタ | `Departments` | 980 × 620 |
| 専門医マスタ | `Specialties` | 980 × 620 |
| 学会マスタ | `Societies` | 980 × 620 |
| システム設定（systemDefault） | `Settings` | 560 × 360 |
| About/クレジット | `About` | 560 × 360 |

FileMaker のポータル（会員診療科・会員専門医・会員学会）は、詳細画面の
タブごとのコレクション型リストボックスに置き換えました。マスタの「一覧から選択」は
ドロップダウン（object 形式 `{values; index; currentValue}`）で、追加は即時 INSERT、
項目編集は「保存」で既存行へ書き戻します。

## スクリプト/操作 → メソッド

| FileMaker の操作 | 4D |
| --- | --- |
| 起動時処理 | `Start`（`SeedData` → `CALL WORKER(1; …)` → `Menu`） |
| 医師一覧の絞り込み | `Doctors_applySearch` / `Doctors_reload`（氏名・カナ・施設名） |
| 新規医師 | `DoctorDetail_init($form; 0)` → `DoctorDetail_save`（未保存のまま閉じれば残らない） |
| 医師削除 | `DoctorDetail_delete`（中間行を先に drop） |
| 診療科/専門医/学会の追加 | `DoctorDetail_addDepartment/addSpecialty/addSociety` |
| 選択行の編集反映 | `DoctorDetail_syncDepartment/syncSpecialty/syncSociety` + `DoctorDetail_save` |
| 行削除 | `DoctorDetail_deleteDepartment/deleteSpecialty/deleteSociety` |
| マスタ一覧/編集/保存/削除 | `Masters_apply/edit/save/delete`（使用中は削除拒否） |
| 設定保存 | `Settings_save` → `CreateSettings`/`updateLog` |
| サンプル投入 | `SeedData`（`Resources/sampleData.json`） |

## 実装しないと決めたもの

- **FileMaker のフレームワーク列**（`作成情報タイムスタンプ` `作成者` `作成名` など）と
  それを使う集計・監査列。4D 側では業務要件に含めていません。
- **`gSystem` のグローバルフィールド**。画面間共有は `Settings` 実体とフォームデータで代替。
- **`blank` テーブル**。空の雛形テーブルなので移植しません。
- **コンテナのシステムロゴ**。原典から画像を復元できないため、設定画面に
  「移植対象外」と明記して代替表示にしています。
- **学会 URL のリンク化**。`c_URL` はほぼ共通の `https://jams.med.or.jp/` なので、
  テキスト保持に留めています。

## データ

`Resources/sampleData.json` は `dev/make_sample_data.py` で `output/fm.json`
（`tools/4dfmp12/fmp2json` の出力）から生成した固定データです。

- 医師 2 名: 田中　花子（1985-11-05 生）、山田　太郎（1972-02-17 生）
- 診療科 39（うち 1 行は全項目空の原典レコード）、専門医 42、学会 139
- 関連: 会員診療科 7、会員専門医 4、会員学会 6（合計 17 join rows）
- 日付は原典のまま（`seedAnchor` による平行移動はしない）
