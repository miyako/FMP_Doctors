// Doctors_reload — rebuilds the doctor list rows.
//
// The FileMaker layout showed the doctor card next to the three join tables;
// the port keeps the list light: name, kana, age, facility, the primary
// department and the counts of 診療科 / 専門医 / 学会 rows.
//
// $form : Object   the Form of the Doctors form

#DECLARE($form : Object)

var $settings : cs.SettingsEntity
$settings:=CreateSettings(New object)
$form.companyName:=$settings.systemTitle

var $filter : Text
$filter:=String($form.search)

var $rows : Collection
$rows:=[]
var $doctor : cs.DoctorsEntity
For each ($doctor; ds.Doctors.all().orderBy("nameKana asc, name asc"))
	var $haystack : Text
	$haystack:=NzText($doctor.name)+NzText($doctor.nameKana)+NzText($doctor.facility)
	If (($filter="") || (Position($filter; $haystack)>0))
		var $row : Object
		$row:=New object
		$row.ID:=$doctor.ID
		$row.name:=NzText($doctor.name)
		$row.nameKana:=NzText($doctor.nameKana)
		$row.age:=$doctor.ageText
		$row.gender:=NzText($doctor.gender)
		$row.facility:=NzText($doctor.facility)
		$row.primaryDepartment:=$doctor.primaryDepartmentName
		$row.departmentCount:=$doctor.doctorDepartments.length
		$row.specialtyCount:=$doctor.doctorSpecialties.length
		$row.societyCount:=$doctor.doctorSocieties.length
		$rows.push($row)
	End if 
End for each 

$form.rows:=$rows
If (($form.selected=Null) && ($rows.length>0))
	$form.selected:=$rows[0]
End if 
$form.status:="医師 "+String($rows.length)+" 名"
