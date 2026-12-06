// DoctorDetail_deleteSociety — removes the selected 学会 join row.

#DECLARE($form : Object)

var $join : cs.DoctorSocietiesEntity
$join:=$form.selectedSociety
If ($join=Null)
	$form.status:="削除する学会を選択してください"
	return 
End if 
If ($join.drop().success)
	$form.selectedSociety:=Null
	DoctorDetail_refresh($form)
	$form.status:="学会を削除しました"
Else 
	$form.status:="削除できませんでした"
End if 
