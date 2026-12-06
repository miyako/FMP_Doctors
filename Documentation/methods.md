# メソッド一覧

`.4dm` ソースの一覧です。`//%attributes` の主な属性は `invisible`（エクスプローラ/実行ダイアログから隠す）です。

## プロジェクトメソッド (`Project/Sources/Methods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Methods/App_lists.4dm` | {"invisible": true} | Value lists used by the ported layouts. FileMaker value lists are not extractable from the .fmp12; these are reconstruc… | #DECLARE($name : Text) : Collection |
| `Project/Sources/Methods/Capture_form.4dm` | {"invisible": true} | Form-data factory for dialog_screenshot_with_data: returns the object the doctor detail needs before its On Load runs. … | #DECLARE($formName : Text) : Object |
| `Project/Sources/Methods/CreateSettings.4dm` | — | CreateSettings — returns the single Settings record (FileMaker systemDefault), creating it with the sample branding whe… | #DECLARE($values : Object) : cs.SettingsEntity |
| `Project/Sources/Methods/DD_make.4dm` | {"invisible": true} | Object-based dropdown data {values; index} selecting $current (index -1 when absent) | #DECLARE($values : Collection; $current : Variant) : Object |
| `Project/Sources/Methods/DD_value.4dm` | {"invisible": true} | Selected value of an object-based dropdown; read from index, never from currentValue (it can keep the placeholder — 4df… | #DECLARE($dd : Object) : Variant |
| `Project/Sources/Methods/DoctorDetail_addDepartment.4dm` | — | DoctorDetail_addDepartment — adds the master picked in 追加 to the doctor's 診療科 list. Writes immediately (the FileMaker p… | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_addSociety.4dm` | — | DoctorDetail_addSociety — adds the master picked in 追加 to the doctor's 学会 list. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_addSpecialty.4dm` | — | DoctorDetail_addSpecialty — adds the master picked in 追加 to the doctor's 専門医 list. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_delete.4dm` | — | DoctorDetail_delete — drops the doctor and its join rows, then closes the dialog. Returns True when the caller should A… | #DECLARE($form : Object) : Boolean |
| `Project/Sources/Methods/DoctorDetail_deleteDepartment.4dm` | — | DoctorDetail_deleteDepartment — removes the selected 診療科 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_deleteSociety.4dm` | — | DoctorDetail_deleteSociety — removes the selected 学会 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_deleteSpecialty.4dm` | — | DoctorDetail_deleteSpecialty — removes the selected 専門医 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_init.4dm` | — | DoctorDetail_init — loads the doctor editor. $form : Object the Form of the DoctorDetail form $doctorID : Integer 0 for… | #DECLARE($form : Object; $doctorID : Integer) |
| `Project/Sources/Methods/DoctorDetail_refresh.4dm` | — | DoctorDetail_refresh — recomputes the read-only bits of the doctor editor: title, age, dropdown selections and the opti… | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_save.4dm` | — | DoctorDetail_save — saves the doctor and every edited join row. Join rows are ordinary ORDA entities bound by the form;… | #DECLARE($form : Object) : Boolean |
| `Project/Sources/Methods/DoctorDetail_saveDepartmentEdit.4dm` | — | DoctorDetail_saveDepartmentEdit — writes the edit dropdown's choice onto the selected 診療科 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_saveSocietyEdit.4dm` | — | DoctorDetail_saveSocietyEdit — writes the edit dropdown's choice onto the selected 学会 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_saveSpecialtyEdit.4dm` | — | DoctorDetail_saveSpecialtyEdit — writes the edit dropdown's choice onto the selected 専門医 join row. | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_syncDepartment.4dm` | — | DoctorDetail_syncDepartment — points the edit dropdown at the selected join row (called on selection change and after r… | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_syncSociety.4dm` | — | DoctorDetail_syncSociety — points the edit dropdown at the selected join row (called on selection change and after relo… | #DECLARE($form : Object) |
| `Project/Sources/Methods/DoctorDetail_syncSpecialty.4dm` | — | DoctorDetail_syncSpecialty — points the edit dropdown at the selected join row (called on selection change and after re… | #DECLARE($form : Object) |
| `Project/Sources/Methods/Doctors_applySearch.4dm` | — | Doctors_applySearch — filters the list as you type (the FileMaker layout used a quick find on 氏名 / 氏名カナ / 所属施設名). | #DECLARE($form : Object) |
| `Project/Sources/Methods/Doctors_reload.4dm` | — | Doctors_reload — rebuilds the doctor list rows. The FileMaker layout showed the doctor card next to the three join tabl… | #DECLARE($form : Object) |
| `Project/Sources/Methods/Formatted_number.4dm` | — | Formatted_number — String() that returns the placeholder for a missing value. $value : Variant number or Null $format :… | #DECLARE($value : Variant; $format : Text; $empty : Text) : Text |
| `Project/Sources/Methods/Hello.4dm` | {"invisible": true} | — | — |
| `Project/Sources/Methods/Masters_apply.4dm` | {"invisible": true} | Masters_apply — reloads the master list for the form's Form.kind ("departments" \| "specialties" \| "societies"). | #DECLARE($form : Object) |
| `Project/Sources/Methods/Masters_delete.4dm` | {"invisible": true} | Masters_delete — refuses while doctor rows still use the master record. | #DECLARE($form : Object) : Text |
| `Project/Sources/Methods/Masters_edit.4dm` | {"invisible": true} | Masters_edit — loads an entity (or Null) into the editor pane. | #DECLARE($form : Object; $entity : 4D.Entity) |
| `Project/Sources/Methods/Masters_save.4dm` | {"invisible": true} | Masters_save — validates and persists the editor entity. | #DECLARE($form : Object) : Boolean |
| `Project/Sources/Methods/NzText.4dm` | {"invisible": true} | NzText — Null-safe Text coercion. String(Null) yields "null" in 4D, so labels built from optional master fields must go… | #DECLARE($v : Variant) : Text |
| `Project/Sources/Methods/OpenWindow.4dm` | — | Opens a form in its own window, reusing an existing window of the same process and title instead of opening a duplicate… | #DECLARE($formName : Text; $title : Text; $data : Object; $blocking : Boolean) |
| `Project/Sources/Methods/SeedData.4dm` | — | SeedData — fills an empty database from Resources/sampleData.json. The JSON is generated from the FileMaker dump of app… | #DECLARE($verbose : Boolean) : Boolean |
| `Project/Sources/Methods/Seed_only.4dm` | {"invisible": true} | Seed_only — recreate/refresh sample data and quit (used by dev/seed_only.sh). | — |
| `Project/Sources/Methods/Settings_save.4dm` | — | Settings_save — persists the settings form and appends to 更新ログ only when the system title actually changed. | #DECLARE($form : Object) : Boolean |
| `Project/Sources/Methods/Start.4dm` | — | FMP_Doctors — 医師名簿 (4D port of Claris sample app 0101) Startup entry point. See the 4dstartup skill for the pattern. | #DECLARE($params : Object) |
| `Project/Sources/Methods/Test_report.4dm` | {"invisible": true} | Test_report — records one assertion of test_all and keeps the line for the final stderr dump. Separate method because 4… | #DECLARE($report : Object; $name : Text; $condition : Boolean; $detail : Text) |
| `Project/Sources/Methods/dialog_screenshot_with_data.4dm` | {"invisible": true} | CLI endpoint: like dialog_screenshot, but with a UI language and a form-data factory. Usage: --startup-method dialog_sc… | — |
| `Project/Sources/Methods/dump_on_err.4dm` | {"invisible": true} | Error handler used by the test harness: reports the first error on stderr. | — |
| `Project/Sources/Methods/goto_page_then_screenshot.4dm` | {"invisible": true} | Called via CALL FORM. Navigates to the requested page, then chains another CALL FORM for the screenshot. The page rende… | — |
| `Project/Sources/Methods/screenshot_and_accept.4dm` | {"invisible": true} | Called via CALL FORM inside a DIALOG context. Takes a screenshot, saves to disk, then accepts and quits. | — |
| `Project/Sources/Methods/test_all.4dm` | {"invisible": true} | test_all — headless acceptance test for FMP_Doctors. Runs the app's own methods against a real data file (no windows, n… | #DECLARE($params : Object) : Object |

## データベースメソッド (`Project/Sources/DatabaseMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/DatabaseMethods/onStartup.4dm` | — | FMP_Doctors — 医師名簿 (4D port of Claris sample app 0101) The start method installs the menu bar and opens the launcher wi… | — |

## フォームメソッド (`Project/Sources/Forms/*/method.4dm`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Forms/About/method.4dm` | — | About — static credit screen. | — |
| `Project/Sources/Forms/Departments/method.4dm` | — | Departments — 診療科マスタ list + editor. | — |
| `Project/Sources/Forms/DoctorDetail/method.4dm` | — | DoctorDetail — doctor editor with the three FileMaker portals as tabs. | — |
| `Project/Sources/Forms/Doctors/method.4dm` | — | Doctors — doctor list (FileMaker 医師情報 layout). | — |
| `Project/Sources/Forms/Menu/method.4dm` | — | Menu — launcher (FileMaker opening screen of app0101). | — |
| `Project/Sources/Forms/Settings/method.4dm` | — | Settings — system title and update log (FileMaker systemDefault). | — |
| `Project/Sources/Forms/Societies/method.4dm` | — | Societies — 学会マスタ list + editor. | — |
| `Project/Sources/Forms/Specialties/method.4dm` | — | Specialties — 専門医マスタ list + editor. | — |

## オブジェクトメソッド (`Project/Sources/Forms/*/ObjectMethods`)

| メソッド | 属性 | 概要 | 宣言 |
| --- | --- | --- | --- |
| `Project/Sources/Forms/Departments/ObjectMethods/btnDelete.4dm` | — | 削除 — refused while doctor rows still use it | — |
| `Project/Sources/Forms/Departments/ObjectMethods/btnNew.4dm` | — | 新規 | — |
| `Project/Sources/Forms/Departments/ObjectMethods/btnSave.4dm` | — | 保存 | — |
| `Project/Sources/Forms/Departments/ObjectMethods/itemList.4dm` | — | selecting a row loads it into the editor | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnAddDepartment.4dm` | — | 追加 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnAddSociety.4dm` | — | 追加 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnAddSpecialty.4dm` | — | 追加 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnApplyDepartment.4dm` | — | 選択を反映 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnApplySociety.4dm` | — | 選択を反映 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnApplySpecialty.4dm` | — | 選択を反映 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnDelete.4dm` | — | 削除 — drops the doctor (and its join rows), then closes the dialog. | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnDeleteDepartment.4dm` | — | 削除 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnDeleteSociety.4dm` | — | 削除 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnDeleteSpecialty.4dm` | — | 削除 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/btnSave.4dm` | — | 保存 | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/itemListDepartment.4dm` | — | Selection change syncs the edit dropdown. | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/itemListSociety.4dm` | — | Selection change syncs the edit dropdown. | — |
| `Project/Sources/Forms/DoctorDetail/ObjectMethods/itemListSpecialty.4dm` | — | Selection change syncs the edit dropdown. | — |
| `Project/Sources/Forms/Doctors/ObjectMethods/btnNew.4dm` | — | Opens a new doctor. | — |
| `Project/Sources/Forms/Doctors/ObjectMethods/btnOpen.4dm` | — | Opens the selected doctor. | — |
| `Project/Sources/Forms/Doctors/ObjectMethods/doctorList.4dm` | — | Double-click opens the doctor detail. | — |
| `Project/Sources/Forms/Doctors/ObjectMethods/searchInput.4dm` | — | Filters the list as you type. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnAbout.4dm` | — | Opens the About screen. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnDepartments.4dm` | — | Opens the 診療科マスタ screen. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnDoctors.4dm` | — | Opens the 医師一覧 screen. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnSettings.4dm` | — | Opens the settings screen. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnSocieties.4dm` | — | Opens the 学会マスタ screen. | — |
| `Project/Sources/Forms/Menu/ObjectMethods/btnSpecialties.4dm` | — | Opens the 専門医マスタ screen. | — |
| `Project/Sources/Forms/Settings/ObjectMethods/btnSave.4dm` | — | 保存 | — |
| `Project/Sources/Forms/Societies/ObjectMethods/btnDelete.4dm` | — | 削除 — refused while doctor rows still use it | — |
| `Project/Sources/Forms/Societies/ObjectMethods/btnNew.4dm` | — | 新規 | — |
| `Project/Sources/Forms/Societies/ObjectMethods/btnSave.4dm` | — | 保存 | — |
| `Project/Sources/Forms/Societies/ObjectMethods/itemList.4dm` | — | selecting a row loads it into the editor | — |
| `Project/Sources/Forms/Specialties/ObjectMethods/btnDelete.4dm` | — | 削除 — refused while doctor rows still use it | — |
| `Project/Sources/Forms/Specialties/ObjectMethods/btnNew.4dm` | — | 新規 | — |
| `Project/Sources/Forms/Specialties/ObjectMethods/btnSave.4dm` | — | 保存 | — |
| `Project/Sources/Forms/Specialties/ObjectMethods/itemList.4dm` | — | selecting a row loads it into the editor | — |
