# フォーム一覧

`Project/Sources/Forms/` にある 8 つのフォームです。各フォームは `form.4DForm`（JSON）、`method.4dm`（フォームメソッド）、必要に応じて `ObjectMethods/`（オブジェクトメソッド）で構成されます。

| フォーム | タイトル | 概要 | 最小サイズ | 余白 | ページ | オブジェクト | 画面 |
| --- | --- | --- | --- | --- | ---: | --- | --- |
| `About` | About | About — static credit screen. | 560×360 (fixed/fixed) | right=0 / bottom=0 | 2 | text×4, rectangle×2, button×1 | ![About](images/about.png) |
| `Departments` | 診療科マスタ | Departments — 診療科マスタ list + editor. | 980×620 (fixed/fixed) | right=0 / bottom=0 | 2 | input×6, text×4, button×4, rectangle×3, listbox×1 | ![診療科マスタ](images/departments.png) |
| `DoctorDetail` | 医師情報 | DoctorDetail — doctor editor with the three FileMaker portals as tabs. | 1040×720 (fixed/fixed) | right=24 / bottom=24 | 5 | text×26, input×21, button×12, dropdown×8, groupBox×6, listbox×3, tab×1 | ![医師情報](images/doctordetail.png)<br>![departments](images/doctordetail_departments.png)<br>![specialties](images/doctordetail_specialties.png)<br>![societies](images/doctordetail_societies.png) |
| `Doctors` | 医師一覧 | Doctors — doctor list (FileMaker 医師情報 layout). | 980×620 (fixed/fixed) | right=0 / bottom=0 | 2 | input×3, button×3, rectangle×2, text×1, listbox×1 | ![医師一覧](images/doctors.png) |
| `Menu` | 医師名簿 | Menu — launcher (FileMaker opening screen of app0101). | 0×0 (fixed/fixed) | right=0 / bottom=0 | 2 | button×6, rectangle×2, text×2, input×1 | ![医師名簿](images/menu.png) |
| `Settings` | 設定 | Settings — system title and update log (FileMaker systemDefault). | 560×320 (fixed/fixed) | right=0 / bottom=0 | 2 | text×4, rectangle×2, button×2, input×2 | ![設定](images/settings.png) |
| `Societies` | 学会マスタ | Societies — 学会マスタ list + editor. | 980×620 (fixed/fixed) | right=0 / bottom=0 | 2 | input×7, text×5, button×4, rectangle×3, listbox×1 | ![学会マスタ](images/societies.png) |
| `Specialties` | 専門医マスタ | Specialties — 専門医マスタ list + editor. | 980×620 (fixed/fixed) | right=0 / bottom=0 | 2 | input×6, text×5, button×4, rectangle×3, listbox×1, dropdown×1 | ![専門医マスタ](images/specialties.png) |

## フォーム別メモ

### About

- フォーム定義: `Project/Sources/Forms/About/form.4DForm`
- ウィンドウタイトル: About
- サイズ: 560×360（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 7
- フォームメソッド: `Project/Sources/Forms/About/method.4dm` — About — static credit screen.

### Departments

- フォーム定義: `Project/Sources/Forms/Departments/form.4DForm`
- ウィンドウタイトル: 診療科マスタ
- サイズ: 980×620（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 18
- フォームメソッド: `Project/Sources/Forms/Departments/method.4dm` — Departments — 診療科マスタ list + editor.
- オブジェクトメソッド:
  - `btnDelete` — 削除 — refused while doctor rows still use it
  - `btnNew` — 新規
  - `btnSave` — 保存
  - `itemList` — selecting a row loads it into the editor

### DoctorDetail

- フォーム定義: `Project/Sources/Forms/DoctorDetail/form.4DForm`
- ウィンドウタイトル: 医師情報
- サイズ: 1040×720（fixed/fixed）、余白: right=24 / bottom=24
- ページ数: 5、オブジェクト数: 77
- フォームメソッド: `Project/Sources/Forms/DoctorDetail/method.4dm` — DoctorDetail — doctor editor with the three FileMaker portals as tabs.
- オブジェクトメソッド:
  - `btnAddDepartment` — 追加
  - `btnAddSociety` — 追加
  - `btnAddSpecialty` — 追加
  - `btnApplyDepartment` — 選択を反映
  - `btnApplySociety` — 選択を反映
  - `btnApplySpecialty` — 選択を反映
  - `btnDelete` — 削除 — drops the doctor (and its join rows), then closes the dialog.
  - `btnDeleteDepartment` — 削除
  - `btnDeleteSociety` — 削除
  - `btnDeleteSpecialty` — 削除
  - `btnSave` — 保存
  - `itemListDepartment` — Selection change syncs the edit dropdown.
  - `itemListSociety` — Selection change syncs the edit dropdown.
  - `itemListSpecialty` — Selection change syncs the edit dropdown.

### Doctors

- フォーム定義: `Project/Sources/Forms/Doctors/form.4DForm`
- ウィンドウタイトル: 医師一覧
- サイズ: 980×620（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 10
- フォームメソッド: `Project/Sources/Forms/Doctors/method.4dm` — Doctors — doctor list (FileMaker 医師情報 layout).
- オブジェクトメソッド:
  - `btnNew` — Opens a new doctor.
  - `btnOpen` — Opens the selected doctor.
  - `doctorList` — Double-click opens the doctor detail.
  - `searchInput` — Filters the list as you type.

### Menu

- フォーム定義: `Project/Sources/Forms/Menu/form.4DForm`
- ウィンドウタイトル: 医師名簿
- サイズ: 0×0（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 11
- フォームメソッド: `Project/Sources/Forms/Menu/method.4dm` — Menu — launcher (FileMaker opening screen of app0101).
- オブジェクトメソッド:
  - `btnAbout` — Opens the About screen.
  - `btnDepartments` — Opens the 診療科マスタ screen.
  - `btnDoctors` — Opens the 医師一覧 screen.
  - `btnSettings` — Opens the settings screen.
  - `btnSocieties` — Opens the 学会マスタ screen.
  - `btnSpecialties` — Opens the 専門医マスタ screen.

### Settings

- フォーム定義: `Project/Sources/Forms/Settings/form.4DForm`
- ウィンドウタイトル: 設定
- サイズ: 560×320（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 10
- フォームメソッド: `Project/Sources/Forms/Settings/method.4dm` — Settings — system title and update log (FileMaker systemDefault).
- オブジェクトメソッド:
  - `btnSave` — 保存

### Societies

- フォーム定義: `Project/Sources/Forms/Societies/form.4DForm`
- ウィンドウタイトル: 学会マスタ
- サイズ: 980×620（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 20
- フォームメソッド: `Project/Sources/Forms/Societies/method.4dm` — Societies — 学会マスタ list + editor.
- オブジェクトメソッド:
  - `btnDelete` — 削除 — refused while doctor rows still use it
  - `btnNew` — 新規
  - `btnSave` — 保存
  - `itemList` — selecting a row loads it into the editor

### Specialties

- フォーム定義: `Project/Sources/Forms/Specialties/form.4DForm`
- ウィンドウタイトル: 専門医マスタ
- サイズ: 980×620（fixed/fixed）、余白: right=0 / bottom=0
- ページ数: 2、オブジェクト数: 20
- フォームメソッド: `Project/Sources/Forms/Specialties/method.4dm` — Specialties — 専門医マスタ list + editor.
- オブジェクトメソッド:
  - `btnDelete` — 削除 — refused while doctor rows still use it
  - `btnNew` — 新規
  - `btnSave` — 保存
  - `itemList` — selecting a row loads it into the editor
