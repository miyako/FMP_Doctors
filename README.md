# FMP_Doctors — 医師名簿（4D 移植版）

Claris の FileMaker サンプルアプリ **0101「医師名簿」**（作者：株式会社スプラッシュ）を
**4D 21.2 LTS** のプロジェクトに移植した学習用サンプルです。

![メニュー](Documentation/images/menu.png)

| 医師一覧 | 医師情報（基本情報） |
| --- | --- |
| ![医師一覧](Documentation/images/doctors.png) | ![医師情報](Documentation/images/doctordetail.png) |

| 診療科・備考 | 専門医・学会 | 学会 |
| --- | --- | --- |
| ![診療科・備考](Documentation/images/doctordetail_departments.png) | ![専門医・学会](Documentation/images/doctordetail_specialties.png) | ![学会](Documentation/images/doctordetail_societies.png) |

| 診療科マスタ | 専門医マスタ | 学会マスタ |
| --- | --- | --- |
| ![診療科マスタ](Documentation/images/departments.png) | ![専門医マスタ](Documentation/images/specialties.png) | ![学会マスタ](Documentation/images/societies.png) |

| 設定 | About |
| --- | --- |
| ![設定](Documentation/images/settings.png) | ![About](Documentation/images/about.png) |

- 原典: <https://content.claris.com/jpapps/0101>
- 4D プロジェクト: `Project/FMP_Doctors.4DProject`（4D 21.2 LTS で作成、`compatibilityVersion: 2102`）
- スクリーンショットは 4D 21.2 LTS（ビルド 100695）で実際にフォームを表示して撮影し、
  Vision OCR で主要ラベルを確認したものです

> このプロジェクトは移植の学習用サンプルであり、株式会社スプラッシュ様および
> Claris International Inc. による承認・保証を示すものではありません。

## これは何か

FileMaker の 10 テーブル構成（`会員` / 3 つのマスタ / 3 つの中間テーブル /
`systemDefault` / `gSystem` / `blank`）と、レイアウト・スクリプトによる画面遷移を、
4D のデータクラス・ORDA リレーション・フォーム・プロジェクトメソッドで組み直したものです。

- **メニュー** … FileMaker の起動画面に相当するランチャー
- **医師情報** … 医師一覧（検索・新規・詳細）。一覧は氏名・カナ・年齢・性別・所属施設・
  代表診療科・各関連件数を表示
- **医師情報（詳細）** … 基本情報タブと、診療科・備考 / 専門医・学会 / 学会のタブ。
  追加・選択反映・削除は中間テーブルへ即時書き込み、項目編集は「保存」で確定
- **診療科マスタ / 専門医マスタ / 学会マスタ** … 一覧＋編集ペイン。使用中レコードの削除は拒否
- **設定** … システムタイトル編集と更新ログ
- **About** … クレジット

FileMaker の計算フィールド（`c_診療科名` `c_領域名` `c_学会名` `年齢` など）と
ポータルのリレーション参照は、ORDA リレーションとエンティティの計算属性
（`departmentLabel` `specialtyLabel` `societyLabel` `ageText`）に置き換えています。

## 動かす

```sh
git clone --recursive https://github.com/miyako/FMP_Doctors.git
```

1. 4D 21.2 LTS で `Project/FMP_Doctors.4DProject` を開きます。
2. データファイルがない場合は 4D が作成し、初回起動時に
   `Resources/sampleData.json`（医師 2 名・診療科 39・専門医 42・学会 139・関連 17 件）が投入されます。
3. スタートアップメソッド `Start` がメニュー画面を開きます。

クローン直後（データファイルなし）でも、コマンドラインからそのまま検証できます。

```sh
./dev/run4d.sh test_all    # データを作り、投入し、31 項目を検証して終了
```

サンプルデータの日付は原典のままです。生年月日・医籍登録年月日・取得年月日は
「今日」に合わせて平行移動しません（学習用サンプルに時系列グラフがないため）。

## 中身

```
Project/Sources/
├── catalog.4DCatalog    8 テーブルとリレーション（ORDA）
├── Classes/             DoctorsEntity と 3 つの中間テーブル Entity（表示用ラベル）
├── DatabaseMethods/     onStartup
├── Forms/               Menu / Doctors / DoctorDetail / Departments / Specialties / Societies / Settings / About
├── Methods/             Start, SeedData, Doctors_*, DoctorDetail_*, Masters_*, Settings_*, test_all ほか
├── styleSheets.css      OS のライト/ダークに追従する色定義
├── menus.json           メニューバー
└── folders.json         エクスプローラのフォルダ構成
Resources/
└── sampleData.json      投入用サンプルデータ
dev/
├── run4d.sh             tool4d 実行ラッパ（pty・ロック・データファイル作成）
├── check.sh             全ゲート（言語・スキーマ・監査・レイアウト・受入テスト）
├── seed_only.sh         サンプルデータだけを作り直す
├── capture.sh           4D 本体でフォームを撮影
└── make_sample_data.py  output/fm.json から Resources/sampleData.json を再生成
Documentation/
├── images/              README 用スクリーンショット
├── Port-mapping.md      FileMaker → 4D の対応表
├── forms.md             フォーム一覧と画面構成
├── methods.md           プロジェクト/フォーム/オブジェクトメソッド一覧
└── classes.md           ORDA エンティティクラス一覧
```

元の FileMaker フィールドと 4D の属性の対応、レイアウト・スクリプトの対応は
[Documentation/Port-mapping.md](Documentation/Port-mapping.md) にまとめています。
フォーム・メソッド・クラスの一覧は
[forms.md](Documentation/forms.md) / [methods.md](Documentation/methods.md) /
[classes.md](Documentation/classes.md) を参照してください。

## 検証

すべてのゲートをまとめて実行できます。

```sh
./dev/check.sh        # 言語検証・スキーマ・監査・レイアウト・受入テスト
```

`./tools/` は `.gitignore` 対象（4D の CLI ツール群）です。素のクローンでは
言語検証とスキーマ検証が `SKIP` になり、残りのゲートはそのまま動きます。
ツールは 4D スキルの `4dtools` で導入できます。

```
0 diagnostics       (tool4d-lsp-stdio validate, 全 .4dm)
catalog ok          (catalog.4DCatalog の DTD 検証)
ok 8 フォーム        (form schema 検証)
8 form(s) audited, 0 finding(s)   (form_audit.py)
ok 8 フォーム        (form_layout_calc.py: 可視矩形の重なりなし)
SUMMARY pass=31 fail=0
```

受入テストはヘッドレス（tool4d）で実データに対して実行します。UI の描画は
4D 本体（GUI）で `FORM SCREENSHOT` を使って撮影します。

```sh
./dev/run4d.sh test_all          # 既存データで実行
FRESH=1 ./dev/run4d.sh test_all  # データを作り直してから実行
./dev/seed_only.sh               # サンプルデータを作り直す
./dev/capture.sh                 # 8 フォームを作業用ディレクトリに撮影
```

## 前提と割り切り

- **UI 言語**: 日本語のみ。原典が日本語のサンプルなので、XLIFF による多言語化はしていません。
- **外観**: フォームの `colorScheme` は固定せず、`Project/Sources/styleSheets.css` の
  `prefers-color-scheme` で OS のライト/ダークに追従します。
- **FileMaker のフレームワーク列**（`作成情報タイムスタンプ` など）は移植対象外です。
  4D 側では ORDA/フォームの標準機能で代替できる範囲に留めています。
- **`gSystem` / `blank`**: グローバル領域と空テーブルは 4D では `Settings` 実体と
  プロジェクトメソッドに置き換え、専用テーブルは作っていません。
- **コンテナ画像**: `systemDefault.システムロゴ` はコンテナで復元できないため、
  設定画面では「移植対象外」と明示し、画像は表示しません。
- **学会 URL**: `学会マスタ.c_URL` はほぼ `https://jams.med.or.jp/` のプレースホルダーです。
  ポートではテキストとして保持し、リンク化はしていません。

## ライセンスと注意

このリポジトリは移植作業の記録・学習用です。原典の著作権・商標は各権利者に帰属します。
