// DoctorDetail_syncDepartment — points the edit dropdown at the selected
// join row (called on selection change and after reload).

#DECLARE($form : Object)

var $selected : cs.DoctorDepartmentsEntity
$selected:=$form.selectedDepartment
var $label : Text
$label:=""
If (($selected#Null) && ($selected.department#Null))
	$label:=NzText($selected.department.code)+" "+NzText($selected.department.name)
End if 
$form.ddDepartmentEdit:=DD_make($form.departmentOptionsLabels; $label)
