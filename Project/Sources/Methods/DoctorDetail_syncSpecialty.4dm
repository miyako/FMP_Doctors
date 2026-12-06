// DoctorDetail_syncSpecialty — points the edit dropdown at the selected
// join row (called on selection change and after reload).

#DECLARE($form : Object)

var $selected : cs.DoctorSpecialtiesEntity
$selected:=$form.selectedSpecialty
var $label : Text
$label:=""
If (($selected#Null) && ($selected.specialty#Null))
	var $baseArea : Text
	$baseArea:=NzText($selected.specialty.baseArea)
	If ($baseArea="")
		$label:=NzText($selected.specialty.areaType)+" "+NzText($selected.specialty.name)
	Else 
		$label:=NzText($selected.specialty.areaType)+" "+$baseArea+" "+NzText($selected.specialty.name)
	End if 
End if 
$form.ddSpecialtyEdit:=DD_make($form.specialtyOptionsLabels; $label)
