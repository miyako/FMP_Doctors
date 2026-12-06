// DoctorDetail — doctor editor with the three FileMaker portals as tabs.

If (FORM Event.code=On Load)
	DoctorDetail_init(Form; Num(Form.doctorID))
End if 
