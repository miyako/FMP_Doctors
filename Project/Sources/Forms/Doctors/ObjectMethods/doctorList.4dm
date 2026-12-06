// Double-click opens the doctor detail.

If (FORM Event.code=On Double Clicked)
	If (Form.selected#Null)
		var $data : Object
		$data:={doctorID: Form.selected.ID}
		OpenWindow("DoctorDetail"; "医師情報"; $data; True)
		Doctors_reload(Form)
	End if 
End if 
