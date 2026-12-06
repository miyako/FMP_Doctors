//%attributes = {"invisible":true}
// Masters_save — validates and persists the editor entity.

#DECLARE($form : Object) : Boolean

var $entity : 4D.Entity
$entity:=$form.edit
If ($entity=Null)
	return False
End if 

var $name : Text
Case of
	: ($form.kind="departments")
		$name:=NzText($entity.name)
	: ($form.kind="specialties")
		$name:=NzText($entity.name)
	: ($form.kind="societies")
		$name:=NzText($entity.name)
Else 
	$name:=""
End case 
If (Trim($name)="")
	$form.message:="名称を入力してください。"
	return False
End if 

If ($form.kind="specialties")
	$entity.areaType:=DD_value($form.ddArea)
	If ($entity.areaType="")
		$entity.areaType:="基本"
	End if 
End if 

If ($entity.isNew())
	$entity.fmId:=Generate UUID
End if 
var $status : Object
$status:=$entity.save()
If ($status.success)
	Masters_apply($form)
	Masters_edit($form; $entity)
	$form.message:="保存しました。"
	return True
End if 
$form.message:="保存できませんでした。"
return False
