//%attributes = {"invisible":true}
// Masters_apply — reloads the master list for the form's Form.kind
// ("departments" | "specialties" | "societies").

#DECLARE($form : Object)

var $items : 4D.EntitySelection
Case of
	: ($form.kind="departments")
		$items:=ds.Departments.all().orderBy("code asc, name asc")
	: ($form.kind="specialties")
		$items:=ds.Specialties.all().orderBy("areaType asc, name asc")
	: ($form.kind="societies")
		$items:=ds.Societies.all().orderBy("nameKana asc, name asc")
Else 
	$items:=ds.Departments.all()
End case 

$form.items:=$items
$form.countText:=String($items.length)+" 件"
If ($form.edit=Null)
	Masters_edit($form; Null)
End if 
