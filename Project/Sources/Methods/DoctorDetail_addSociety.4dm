// DoctorDetail_addSociety — adds the master picked in 追加 to the doctor's
// 学会 list.

#DECLARE($form : Object)

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor
If ($doctor.isNew())
	$form.status:="先に医師情報を保存してください"
	return 
End if 

var $index : Integer
$index:=Num($form.ddSocietyAdd.index)
If (($index<0) || ($index>=$form.societyOptions.length))
	$form.status:="学会を選択してください"
	return 
End if 

var $societyID : Integer
$societyID:=$form.societyOptions[$index].id
var $existing : cs.DoctorSocietiesEntity
For each ($existing; $doctor.doctorSocieties)
	If ($existing.societyID=$societyID)
		$form.status:="その学会は登録済みです"
		return 
	End if 
End for each 

var $join : cs.DoctorSocietiesEntity
$join:=ds.DoctorSocieties.new()
$join.fmId:=Generate UUID
$join.doctorID:=$doctor.ID
$join.societyID:=$societyID
$join.memberNumber:=""
$join.note:=""
var $status : Object
$status:=$join.save()
If ($status.success)
	DoctorDetail_refresh($form)
	$form.status:="学会を追加しました"
Else 
	$form.status:="追加できませんでした"
End if 
