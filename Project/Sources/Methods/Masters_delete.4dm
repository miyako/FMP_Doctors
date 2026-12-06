//%attributes = {"invisible":true}
// Masters_delete — refuses while doctor rows still use the master record.

#DECLARE($form : Object) : Text

var $entity : 4D.Entity
$entity:=$form.edit
If ($entity=Null)
	return "削除する項目を選択してください。"
End if 
If ($entity.isNew())
	Masters_edit($form; Null)
	return ""
End if 

var $used : Integer
Case of
	: ($form.kind="departments")
		$used:=$entity.doctorDepartments.length+$entity.primaryDoctors.length
	: ($form.kind="specialties")
		$used:=$entity.doctorSpecialties.length
	: ($form.kind="societies")
		$used:=$entity.doctorSocieties.length
Else 
	$used:=0
End case 
If ($used>0)
	return "使用中のため削除できません（"+String($used)+" 件）。"
End if 
If ($entity.drop().success)
	Masters_apply($form)
	Masters_edit($form; Null)
	return ""
End if 
return "削除できませんでした。"
