//%attributes = {"invisible":true}
// test_all — headless acceptance test for FMP_Doctors.
//
// Runs the app's own methods against a real data file (no windows, no GUI) and
// prints "PASS ..."/"FAIL ..." plus a SUMMARY line to stderr. See README for
// the command line; dev/run4d.sh wraps it.
//
// It leaves the database as it found it: the doctor, masters and join rows
// asserted here come from Resources/sampleData.json, and the records inserted
// by the test are deleted again.

#DECLARE($params : Object) : Object

ON ERR CALL("dump_on_err"; ek local)

var $report : Object
$report:={pass: 0; fail: 0; lines: []}

// ---- seeding ---------------------------------------------------------------
var $seeded : Boolean
$seeded:=SeedData(True)
var $doctorCount : Integer
$doctorCount:=ds.Doctors.all().length
var $deptCount : Integer
$deptCount:=ds.Departments.all().length
var $specCount : Integer
$specCount:=ds.Specialties.all().length
var $socCount : Integer
$socCount:=ds.Societies.all().length
var $joinCount : Integer
$joinCount:=ds.DoctorDepartments.all().length+ds.DoctorSpecialties.all().length+ds.DoctorSocieties.all().length
Test_report($report; "seed"; ($doctorCount=2) && ($deptCount=39) && ($specCount=42) && ($socCount=139) && ($joinCount=17); "doctors="+String($doctorCount)+" depts="+String($deptCount)+" specs="+String($specCount)+" societies="+String($socCount)+" joins="+String($joinCount)+" seeded="+String($seeded))

// ---- doctor + relations ----------------------------------------------------
var $doctor : cs.DoctorsEntity
$doctor:=ds.Doctors.query("name = :1"; "田中　花子").first()
Test_report($report; "doctor found"; ($doctor#Null); "")

If ($doctor#Null)
	Test_report($report; "age computed"; (Num($doctor.ageText)>0); $doctor.ageText)
	Test_report($report; "primary department"; (String($doctor.primaryDepartmentName)#""); $doctor.primaryDepartmentName)
	Test_report($report; "department joins"; ($doctor.doctorDepartments.length=4); String($doctor.doctorDepartments.length))
	Test_report($report; "specialty joins"; ($doctor.doctorSpecialties.length=3); String($doctor.doctorSpecialties.length))
	Test_report($report; "society joins"; ($doctor.doctorSocieties.length=5); String($doctor.doctorSocieties.length))
	var $firstDept : cs.DoctorDepartmentsEntity
	$firstDept:=$doctor.doctorDepartments.orderBy("ID asc").first()
	Test_report($report; "department label"; (String($firstDept.departmentLabel)#""); $firstDept.departmentLabel)
	var $firstSpec : cs.DoctorSpecialtiesEntity
	$firstSpec:=$doctor.doctorSpecialties.orderBy("ID asc").first()
	Test_report($report; "specialty label"; (String($firstSpec.specialtyLabel)#""); $firstSpec.specialtyLabel+" / "+$firstSpec.acquiredLabel)
	var $firstSoc : cs.DoctorSocietiesEntity
	$firstSoc:=$doctor.doctorSocieties.orderBy("ID asc").first()
	Test_report($report; "society label"; (String($firstSoc.societyLabel)#""); $firstSoc.societyLabel+" / "+String($firstSoc.memberNumber))
End if 

// ---- doctor list -----------------------------------------------------------
var $list : Object
$list:={search: ""}
Doctors_reload($list)
Test_report($report; "doctor list"; ($list.rows.length=2); "rows="+String($list.rows.length))
$list.search:="田中"
Doctors_applySearch($list)
Test_report($report; "doctor search hit"; (($list.rows.length=1) && ($list.rows[0].name="田中　花子")); "rows="+String($list.rows.length))
$list.search:="該当なし"
Doctors_applySearch($list)
Test_report($report; "doctor search miss"; ($list.rows.length=0); $list.status)

// ---- doctor detail ---------------------------------------------------------
var $form : Object
$form:={}
DoctorDetail_init($form; $doctor.ID)
Test_report($report; "detail init"; (($form.doctor#Null) && ($form.departmentOptions.length=39) && ($form.specialtyOptions.length=42) && ($form.societyOptions.length=139)); $form.doctorTitle)
Test_report($report; "detail counts"; (String($form.doctorCountText)#""); $form.doctorCountText)

// validation refuses an empty name instead of storing it
var $beforeName : Text
$beforeName:=$form.doctor.name
$form.doctor.name:=""
var $saved : Boolean
$saved:=DoctorDetail_save($form)
Test_report($report; "refuse empty name"; (($saved=False) && ($form.status="氏名を入力してください")); $form.status)
$form.doctor.name:=$beforeName

// add then delete one specialty join row
var $specID : Integer
$specID:=-1
var $opt : Object
var $i : Integer
For ($i; 1; $form.specialtyOptions.length)
	var $used : Boolean
	$used:=False
	var $existing : cs.DoctorSpecialtiesEntity
	For each ($existing; $form.doctor.doctorSpecialties)
		If ($existing.specialtyID=$form.specialtyOptions[$i-1].id)
			$used:=True
		End if 
	End for each 
	If ($used=False)
		$specID:=$form.specialtyOptions[$i-1].id
		$form.ddSpecialtyAdd.index:=$i-1
		break 
	End if 
End for 
var $specCountBefore : Integer
$specCountBefore:=$form.doctor.doctorSpecialties.length
DoctorDetail_addSpecialty($form)
Test_report($report; "add specialty"; (($form.doctor.doctorSpecialties.length=($specCountBefore+1)) && ($specID>0)); $form.status)
var $newSpec : cs.DoctorSpecialtiesEntity
$newSpec:=Null
For each ($existing; $form.doctor.doctorSpecialties)
	If ($existing.specialtyID=$specID)
		$newSpec:=$existing
	End if 
End for each 
$form.selectedSpecialty:=$newSpec
DoctorDetail_deleteSpecialty($form)
Test_report($report; "delete specialty"; (($form.doctor.doctorSpecialties.length=$specCountBefore) && ($newSpec=Null || ds.DoctorSpecialties.get($newSpec.ID)=Null)); $form.status)

// save the untouched doctor again (join rows are persisted by the same path)
$saved:=DoctorDetail_save($form)
Test_report($report; "save doctor"; $saved; $form.status)

// ---- new doctor lifecycle ---------------------------------------------------
var $draft : Object
$draft:={}
DoctorDetail_init($draft; 0)
$draft.doctor.name:="試験　一郎"
$draft.doctor.nameKana:="シケン イチロウ"
$saved:=DoctorDetail_save($draft)
var $draftID : Integer
$draftID:=$draft.doctor.ID
Test_report($report; "save new doctor"; (($saved) && ($draftID>0) && (ds.Doctors.get($draftID)#Null)); $draft.status)
Test_report($report; "new doctor cleanup"; DoctorDetail_delete($draft); "id="+String($draftID))
Test_report($report; "new doctor dropped"; (ds.Doctors.get($draftID)=Null); "")

// ---- masters ----------------------------------------------------------------
var $master : Object
$master:={kind: "departments"; dataClass: "Departments"}
Masters_apply($master)
Test_report($report; "departments list"; ($master.items.length=39); String($master.items.length))
$master.kind:="specialties"
$master.dataClass:="Specialties"
Masters_apply($master)
Test_report($report; "specialties list"; ($master.items.length=42); String($master.items.length))
$master.kind:="societies"
$master.dataClass:="Societies"
Masters_apply($master)
Test_report($report; "societies list"; ($master.items.length=139); String($master.items.length))

// master validation + a throwaway row
$master.kind:="departments"
$master.dataClass:="Departments"
Masters_apply($master)
$master.edit:=ds.Departments.new()
Masters_save($master)
Test_report($report; "master refuse empty"; (($master.message="名称を入力してください。") && ($master.edit.isNew())); $master.message)
$master.edit.code:="T1"
$master.edit.name:="試験診療科"
$master.edit.nameKana:="しけんしんりょうか"
Masters_save($master)
var $masterID : Integer
$masterID:=$master.edit.ID
Test_report($report; "master save"; (($masterID>0) && (ds.Departments.get($masterID)#Null)); $master.message)
var $deleteMsg : Text
$deleteMsg:=Masters_delete($master)
Test_report($report; "master delete"; (($deleteMsg="") && (ds.Departments.get($masterID)=Null)); $deleteMsg)

// a used master must refuse deletion
var $usedDept : cs.DepartmentsEntity
$usedDept:=ds.Departments.query("name = :1"; "循環器科").first()
$master.edit:=$usedDept
$deleteMsg:=Masters_delete($master)
Test_report($report; "master used refused"; (Position("使用中"; $deleteMsg)>0); $deleteMsg)
Masters_edit($master; Null)

// ---- settings ---------------------------------------------------------------
var $settings : cs.SettingsEntity
$settings:=CreateSettings(New object)
Test_report($report; "settings"; (($settings#Null) && ($settings.systemTitle#"")); $settings.systemTitle)
var $settingsForm : Object
$settingsForm:={systemTitle: $settings.systemTitle; logText: ""}
var $settingsSaved : Boolean
$settingsSaved:=Settings_save($settingsForm)
Test_report($report; "settings save"; $settingsSaved; $settingsForm.status)

// ---- report -----------------------------------------------------------------
var $line : Text
For each ($line; $report.lines)
	LOG EVENT(Into system standard outputs; $line)
End for each 
LOG EVENT(Into system standard outputs; "SUMMARY pass="+String($report.pass)+" fail="+String($report.fail))
QUIT 4D
return $report
