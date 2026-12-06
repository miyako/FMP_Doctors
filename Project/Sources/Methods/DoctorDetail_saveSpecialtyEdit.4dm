// DoctorDetail_saveSpecialtyEdit — writes the edit dropdown's choice onto the
// selected 専門医 join row.

#DECLARE($form : Object)

var $join : cs.DoctorSpecialtiesEntity
$join:=$form.selectedSpecialty
If ($join=Null)
	return 
End if 
var $index : Integer
$index:=Num($form.ddSpecialtyEdit.index)
If (($index<0) || ($index>=$form.specialtyOptions.length))
	$form.status:="専門医を選択してください"
	return 
End if 
$join.specialtyID:=$form.specialtyOptions[$index].id
If ($join.save().success)
	$form.status:="専門医を更新しました"
	DoctorDetail_refresh($form)
Else 
	$form.status:="更新できませんでした"
End if 
