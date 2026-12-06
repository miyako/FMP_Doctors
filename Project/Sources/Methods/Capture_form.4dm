//%attributes = {"invisible":true}
// Form-data factory for dialog_screenshot_with_data: returns the object the
// doctor detail needs before its On Load runs. The master forms set their own
// Form.kind in method.4dm.

#DECLARE($formName : Text) : Object

var $form : Object
$form:={}

If ($formName="DoctorDetail")
	var $doctor : cs.DoctorsEntity
	$doctor:=ds.Doctors.query("name = :1"; "田中　花子").first()
	If ($doctor#Null)
		$form.doctorID:=$doctor.ID
	End if 
End if 

return $form
