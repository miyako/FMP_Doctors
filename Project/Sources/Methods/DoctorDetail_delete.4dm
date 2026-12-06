// DoctorDetail_delete — drops the doctor and its join rows, then closes the
// dialog. Returns True when the caller should ACCEPT.

#DECLARE($form : Object) : Boolean

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor

If ($doctor=Null)
	return True
End if 
If ($doctor.isNew())
	// nothing was ever written: closing the window discards the draft
	return True
End if 

var $join : 4D.Entity
For each ($join; $doctor.doctorDepartments)
	$join.drop()
End for each 
For each ($join; $doctor.doctorSpecialties)
	$join.drop()
End for each 
For each ($join; $doctor.doctorSocieties)
	$join.drop()
End for each 

var $status : Object
$status:=$doctor.drop()
If ($status.success=False)
	$form.status:="削除できませんでした："+String($status.statusText)
	return False
End if 
return True
