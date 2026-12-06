// DoctorDetail_addDepartment — adds the master picked in 追加 to the doctor's
// 診療科 list. Writes immediately (the FileMaker portal behaved the same).

#DECLARE($form : Object)

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor
If ($doctor.isNew())
	$form.status:="先に医師情報を保存してください"
	return 
End if 

var $index : Integer
$index:=Num($form.ddDepartmentAdd.index)
If (($index<0) || ($index>=$form.departmentOptions.length))
	$form.status:="診療科を選択してください"
	return 
End if 

var $departmentID : Integer
$departmentID:=$form.departmentOptions[$index].id
var $existing : cs.DoctorDepartmentsEntity
For each ($existing; $doctor.doctorDepartments)
	If ($existing.departmentID=$departmentID)
		$form.status:="その診療科は登録済みです"
		return 
	End if 
End for each 

var $join : cs.DoctorDepartmentsEntity
$join:=ds.DoctorDepartments.new()
$join.fmId:=Generate UUID
$join.doctorID:=$doctor.ID
$join.departmentID:=$departmentID
$join.note:=""
var $status : Object
$status:=$join.save()
If ($status.success)
	DoctorDetail_refresh($form)
	$form.status:="診療科を追加しました"
Else 
	$form.status:="追加できませんでした"
End if 
