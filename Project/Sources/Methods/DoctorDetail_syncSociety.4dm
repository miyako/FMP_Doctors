// DoctorDetail_syncSociety — points the edit dropdown at the selected join
// row (called on selection change and after reload).

#DECLARE($form : Object)

var $selected : cs.DoctorSocietiesEntity
$selected:=$form.selectedSociety
var $label : Text
$label:=""
If (($selected#Null) && ($selected.society#Null))
	$label:=NzText($selected.society.societyNumber)+" "+NzText($selected.society.name)
End if 
$form.ddSocietyEdit:=DD_make($form.societyOptionsLabels; $label)
