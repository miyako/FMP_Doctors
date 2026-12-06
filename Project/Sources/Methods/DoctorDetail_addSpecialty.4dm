// DoctorDetail_addSpecialty — adds the master picked in 追加 to the doctor's
// 専門医 list.

#DECLARE($form : Object)

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor
If ($doctor.isNew())
	$form.status:="先に医師情報を保存してください"
	return 
End if 

var $index : Integer
$index:=Num($form.ddSpecialtyAdd.index)
If (($index<0) || ($index>=$form.specialtyOptions.length))
	$form.status:="専門医を選択してください"
	return 
End if 

var $specialtyID : Integer
$specialtyID:=$form.specialtyOptions[$index].id
var $existing : cs.DoctorSpecialtiesEntity
For each ($existing; $doctor.doctorSpecialties)
	If ($existing.specialtyID=$specialtyID)
		$form.status:="その専門医は登録済みです"
		return 
	End if 
End for each 

var $join : cs.DoctorSpecialtiesEntity
$join:=ds.DoctorSpecialties.new()
$join.fmId:=Generate UUID
$join.doctorID:=$doctor.ID
$join.specialtyID:=$specialtyID
$join.acquiredOn:=Current date
$join.note:=""
var $status : Object
$status:=$join.save()
If ($status.success)
	DoctorDetail_refresh($form)
	$form.status:="専門医を追加しました"
Else 
	$form.status:="追加できませんでした"
End if 
