// DoctorDetail_deleteDepartment — removes the selected 診療科 join row.

#DECLARE($form : Object)

var $join : cs.DoctorDepartmentsEntity
$join:=$form.selectedDepartment
If ($join=Null)
	$form.status:="削除する診療科を選択してください"
	return 
End if 
If ($join.drop().success)
	$form.selectedDepartment:=Null
	DoctorDetail_refresh($form)
	$form.status:="診療科を削除しました"
Else 
	$form.status:="削除できませんでした"
End if 
