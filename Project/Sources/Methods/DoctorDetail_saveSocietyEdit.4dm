// DoctorDetail_saveSocietyEdit — writes the edit dropdown's choice onto the
// selected 学会 join row.

#DECLARE($form : Object)

var $join : cs.DoctorSocietiesEntity
$join:=$form.selectedSociety
If ($join=Null)
	return 
End if 
var $index : Integer
$index:=Num($form.ddSocietyEdit.index)
If (($index<0) || ($index>=$form.societyOptions.length))
	$form.status:="学会を選択してください"
	return 
End if 
$join.societyID:=$form.societyOptions[$index].id
If ($join.save().success)
	$form.status:="学会を更新しました"
	DoctorDetail_refresh($form)
Else 
	$form.status:="更新できませんでした"
End if 
