// DoctorDetail_refresh — recomputes the read-only bits of the doctor editor:
// title, age, dropdown selections and the option lists used by 追加.
//
// $form : Object   the Form of the DoctorDetail form

#DECLARE($form : Object)

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor
If (($doctor#Null) && (Not($doctor.isNew())))
	$doctor:=ds.Doctors.get($doctor.ID)
	$form.doctor:=$doctor
End if 

If ($form.isNew)
	$form.doctorTitle:="新規医師"
Else 
	$form.doctorTitle:=NzText($doctor.name)+" 先生"
End if 
$form.ageText:=$doctor.ageText
$form.doctorCountText:="診療科 "+String($doctor.doctorDepartments.length)+" / 専門医 "+String($doctor.doctorSpecialties.length)+" / 学会 "+String($doctor.doctorSocieties.length)

// gender dropdown
$form.ddGender:=DD_make(App_lists("genders"); $doctor.gender)

// option lists for the three 追加 dropdowns and the representative department
$form.departmentOptions:=[]
$form.departmentOptionsLabels:=[]
var $departmentLabels : Collection
$departmentLabels:=[]
var $department : cs.DepartmentsEntity
For each ($department; ds.Departments.all().orderBy("code asc, name asc"))
	var $label : Text
	$label:=NzText($department.code)+" "+NzText($department.name)
	$form.departmentOptions.push(New object("id"; $department.ID; "label"; $label))
	$departmentLabels.push($label)
	$form.departmentOptionsLabels.push($label)
End for each 
$form.ddDepartmentAdd:=DD_make($departmentLabels; "")
$form.ddDepartmentEdit:=DD_make($departmentLabels; "")

$form.specialtyOptions:=[]
$form.specialtyOptionsLabels:=[]
var $specialtyLabels : Collection
$specialtyLabels:=[]
var $specialty : cs.SpecialtiesEntity
For each ($specialty; ds.Specialties.all().orderBy("areaType asc, name asc"))
	var $baseArea : Text
	$baseArea:=NzText($specialty.baseArea)
	If ($baseArea="")
		$label:=NzText($specialty.areaType)+" "+NzText($specialty.name)
	Else 
		$label:=NzText($specialty.areaType)+" "+$baseArea+" "+NzText($specialty.name)
	End if 
	$form.specialtyOptions.push(New object("id"; $specialty.ID; "label"; $label))
	$specialtyLabels.push($label)
	$form.specialtyOptionsLabels.push($label)
End for each 
$form.ddSpecialtyAdd:=DD_make($specialtyLabels; "")
$form.ddSpecialtyEdit:=DD_make($specialtyLabels; "")

$form.societyOptions:=[]
$form.societyOptionsLabels:=[]
var $societyLabels : Collection
$societyLabels:=[]
var $society : cs.SocietiesEntity
For each ($society; ds.Societies.all().orderBy("nameKana asc, name asc"))
	$label:=NzText($society.societyNumber)+" "+NzText($society.name)
	$form.societyOptions.push(New object("id"; $society.ID; "label"; $label))
	$societyLabels.push($label)
	$form.societyOptionsLabels.push($label)
End for each 
$form.ddSocietyAdd:=DD_make($societyLabels; "")
$form.ddSocietyEdit:=DD_make($societyLabels; "")

// representative department (FileMaker 外部キー_会員診療科 -> one join row)
var $primaryLabel : Text
$primaryLabel:=""
If ($doctor.primaryDepartment#Null)
	$primaryLabel:=NzText($doctor.primaryDepartment.code)+" "+NzText($doctor.primaryDepartment.name)
End if 
$form.ddPrimaryDepartment:=DD_make($departmentLabels; $primaryLabel)

DoctorDetail_syncDepartment($form)
DoctorDetail_syncSpecialty($form)
DoctorDetail_syncSociety($form)
