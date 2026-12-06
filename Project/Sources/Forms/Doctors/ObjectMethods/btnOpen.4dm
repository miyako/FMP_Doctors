// Opens the selected doctor.

If (Form.selected#Null)
	var $data : Object
	$data:={doctorID: Form.selected.ID}
	OpenWindow("DoctorDetail"; "医師情報"; $data; True)
	Doctors_reload(Form)
End if 
