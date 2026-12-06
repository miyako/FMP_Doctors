//%attributes = {"invisible":true}
// Masters_edit — loads an entity (or Null) into the editor pane.

#DECLARE($form : Object; $entity : 4D.Entity)

$form.edit:=$entity
Case of
	: ($entity=Null)
		$form.editTitle:="一覧から選択するか、新規を押してください"
	: ($entity.isNew())
		$form.editTitle:="新規登録"
	: ($form.kind="departments")
		$form.editTitle:="編集："+NzText($entity.code)+" "+NzText($entity.name)
	: ($form.kind="specialties")
		$form.editTitle:="編集："+NzText($entity.name)
	Else 
		$form.editTitle:="編集："+NzText($entity.name)
End case 
$form.message:=""
If ($form.kind="specialties")
	$form.ddArea:=DD_make(App_lists("specialtyAreaTypes"); ($entity=Null) ? "基本" : $entity.areaType)
Else 
	$form.ddArea:=Null
End if 
