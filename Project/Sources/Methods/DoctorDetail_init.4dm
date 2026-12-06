// DoctorDetail_init — loads the doctor editor.
//
// $form     : Object   the Form of the DoctorDetail form
// $doctorID : Integer  0 for a new doctor, otherwise Doctors.ID
//
// The form binds basic fields straight to the entity. Join tables are edited
// through the related ORDA collections (doctorDepartments / doctorSpecialties
// / doctorSocieties); the dropdown helpers below only carry the *choice* of
// master record, the foreign keys are resolved on save / on add.

#DECLARE($form : Object; $doctorID : Integer)

var $settings : cs.SettingsEntity
$settings:=CreateSettings(New object)
$form.companyName:=$settings.systemTitle
$form.status:=""
$form.selectedDepartment:=Null
$form.selectedSpecialty:=Null
$form.selectedSociety:=Null

If (($doctorID>0) && (ds.Doctors.get($doctorID)#Null))
	$form.doctor:=ds.Doctors.get($doctorID)
Else 
	$form.doctor:=ds.Doctors.new()
End if 
$form.isNew:=$form.doctor.isNew()

DoctorDetail_refresh($form)
