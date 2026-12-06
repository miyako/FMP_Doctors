// DoctorDetail_saveDepartmentEdit — writes the edit dropdown's choice onto
// the selected 診療科 join row.

#DECLARE($form : Object)

var $join : cs.DoctorDepartmentsEntity
$join:=$form.selectedDepartment
If ($join=Null)
	return 
End if 
var $index : Integer
$index:=Num($form.ddDepartmentEdit.index)
If (($index<0) || ($index>=$form.departmentOptions.length))
	$form.status:="診療科を選択してください"
	return 
End if 
$join.departmentID:=$form.departmentOptions[$index].id
If ($join.save().success)
	$form.status:="診療科を更新しました"
	DoctorDetail_refresh($form)
Else 
	$form.status:="更新できませんでした"
End if 
