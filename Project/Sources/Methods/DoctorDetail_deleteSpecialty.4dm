// DoctorDetail_deleteSpecialty — removes the selected 専門医 join row.

#DECLARE($form : Object)

var $join : cs.DoctorSpecialtiesEntity
$join:=$form.selectedSpecialty
If ($join=Null)
	$form.status:="削除する専門医を選択してください"
	return 
End if 
If ($join.drop().success)
	$form.selectedSpecialty:=Null
	DoctorDetail_refresh($form)
	$form.status:="専門医を削除しました"
Else 
	$form.status:="削除できませんでした"
End if 
