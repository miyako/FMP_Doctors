// DoctorDetail_save — saves the doctor and every edited join row.
//
// Join rows are ordinary ORDA entities bound by the form; 追加/削除 write
// immediately, while field edits on an existing row wait for 保存 here.

#DECLARE($form : Object) : Boolean

var $doctor : cs.DoctorsEntity
$doctor:=$form.doctor

If (Trim(NzText($doctor.name))="")
	$form.status:="氏名を入力してください"
	return False
End if 

If ($doctor.isNew())
	$doctor.fmId:=Generate UUID
End if 

$doctor.gender:=DD_value($form.ddGender)
var $primaryIndex : Integer
$primaryIndex:=Num($form.ddPrimaryDepartment.index)
If (($primaryIndex>=0) && ($primaryIndex<$form.departmentOptions.length))
	$doctor.primaryDepartmentID:=$form.departmentOptions[$primaryIndex].id
Else 
	$doctor.primaryDepartmentID:=Null
End if 

var $status : Object
$status:=$doctor.save()
If ($status.success=False)
	$form.status:="保存できませんでした："+String($status.statusText)
	return False
End if 

$form.isNew:=$doctor.isNew()

// persist join rows edited through the bound inputs
var $join : 4D.Entity
var $joinStatus : Object
For each ($join; $doctor.doctorDepartments)
	$joinStatus:=$join.save()
	If ($joinStatus.success=False)
		$form.status:="診療科の保存に失敗しました"
		return False
	End if 
End for each 
For each ($join; $doctor.doctorSpecialties)
	$joinStatus:=$join.save()
	If ($joinStatus.success=False)
		$form.status:="専門医の保存に失敗しました"
		return False
	End if 
End for each 
For each ($join; $doctor.doctorSocieties)
	$joinStatus:=$join.save()
	If ($joinStatus.success=False)
		$form.status:="学会の保存に失敗しました"
		return False
	End if 
End for each 

DoctorDetail_refresh($form)
$form.status:="保存しました"
return True
