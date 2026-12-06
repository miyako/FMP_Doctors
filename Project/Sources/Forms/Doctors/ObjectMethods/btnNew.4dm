// Opens a new doctor.

var $data : Object
$data:={doctorID: 0}
OpenWindow("DoctorDetail"; "新規医師"; $data; True)
Doctors_reload(Form)
