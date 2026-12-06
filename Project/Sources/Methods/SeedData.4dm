// SeedData — fills an empty database from Resources/sampleData.json.
//
// The JSON is generated from the FileMaker dump of app0101 by
// dev/make_sample_data.py, so the doctors, masters and join rows are the
// original records (the FileMaker UUIDs are kept as `fmId`). Dates are kept
// as in the source file: 生年月日 must not move, and there is no time-series
// chart that would benefit from a "today" anchor.
//
// Silent by design: it is called from Start before the launcher opens and
// from test_all in headless runs. It does nothing when the database already
// holds a doctor.

#DECLARE($verbose : Boolean) : Boolean

If (ds.Doctors.all().length>0)
	return False
End if 

var $file : 4D.File
$file:=Folder(fk resources folder).file("sampleData.json")
If (Not($file.exists))
	// no sample data file: keep the app usable with one settings row
	CreateSettings(New object)
	return False
End if 

var $data : Object
$data:=JSON Parse($file.getText())
var $info : Object
$info:={doctors: 0; departments: 0; specialties: 0; societies: 0; joins: 0}

// masters first so the join rows can resolve fmId -> ID
var $fmToID : Object
$fmToID:={}

var $rows : Collection
var $row : Object
var $entity : 4D.Entity
var $status : Object

$rows:=[]
For each ($row; $data.departments)
	$rows.push(New object("fmId"; $row.fmId; "code"; $row.code; "name"; $row.name; "nameKana"; $row.nameKana))
End for each 
For each ($row; $rows)
	$entity:=ds.Departments.new()
	$entity.fromObject($row)
	$status:=$entity.save()
	If ($status.success)
		$fmToID["d"+$row.fmId]:=$entity.ID
		$info.departments:=$info.departments+1
	End if 
End for each 

$rows:=[]
For each ($row; $data.specialties)
	$rows.push(New object("fmId"; $row.fmId; "areaType"; $row.areaType; "baseArea"; $row.baseArea; "name"; $row.name; "nameKana"; $row.nameKana))
End for each 
For each ($row; $rows)
	$entity:=ds.Specialties.new()
	$entity.fromObject($row)
	$status:=$entity.save()
	If ($status.success)
		$fmToID["s"+$row.fmId]:=$entity.ID
		$info.specialties:=$info.specialties+1
	End if 
End for each 

$rows:=[]
For each ($row; $data.societies)
	$rows.push(New object("fmId"; $row.fmId; "societyNumber"; $row.societyNumber; "name"; $row.name; "url"; $row.url; "nameKana"; $row.nameKana))
End for each 
For each ($row; $rows)
	$entity:=ds.Societies.new()
	$entity.fromObject($row)
	$status:=$entity.save()
	If ($status.success)
		$fmToID["c"+$row.fmId]:=$entity.ID
		$info.societies:=$info.societies+1
	End if 
End for each 

var $doctor : Object
var $doc : cs.DoctorsEntity
var $primaryDepartmentFm : Text
var $primaryDepartmentID : Integer
For each ($doctor; $data.doctors)
	$doc:=ds.Doctors.new()
	$doc.fmId:=$doctor.fmId
	$doc.name:=$doctor.name
	$doc.nameKana:=$doctor.nameKana
	If (Value type($doctor.birthDate)=Is text)
		If ($doctor.birthDate#"")
			$doc.birthDate:=Date($doctor.birthDate)
		End if 
	End if 
	If (Value type($doctor.birthDate)=Is date)
		$doc.birthDate:=$doctor.birthDate
	End if 
	$doc.gender:=$doctor.gender
	$doc.licenseNumber:=$doctor.licenseNumber
	If (Value type($doctor.licenseDate)=Is text)
		If ($doctor.licenseDate#"")
			$doc.licenseDate:=Date($doctor.licenseDate)
		End if 
	End if 
	If (Value type($doctor.licenseDate)=Is date)
		$doc.licenseDate:=$doctor.licenseDate
	End if 
	$doc.jmaMemberId:=$doctor.jmaMemberId
	$doc.facility:=$doctor.facility
	$doc.phone:=$doctor.phone
	$doc.postalCode:=$doctor.postalCode
	$doc.address:=$doctor.address
	$doc.email:=$doctor.email
	$doc.note:=$doctor.note
	$primaryDepartmentFm:=$doctor.primaryDepartmentFmId
	If (Value type($primaryDepartmentFm)=Is text)
		If ($primaryDepartmentFm#"")
			$primaryDepartmentID:=$fmToID["d"+$primaryDepartmentFm]
			If (Value type($primaryDepartmentID)=Is longint)
				$doc.primaryDepartmentID:=$primaryDepartmentID
			End if 
		End if 
	End if 
	$status:=$doc.save()
	If ($status.success=False)
		LOG EVENT(Into system standard outputs; "SeedData: doctor save failed - "+String($status.statusText))
		continue 
	End if 
	$info.doctors:=$info.doctors+1

	var $join : Object
	var $jid : Integer
	For each ($join; $doctor.departments)
		$jid:=$fmToID["d"+$join.departmentFmId]
		If (Value type($jid)=Is longint)
			$entity:=ds.DoctorDepartments.new()
			$entity.fmId:=$join.fmId
			$entity.doctorID:=$doc.ID
			$entity.departmentID:=$jid
			$entity.note:=$join.note
			If ($entity.save().success)
				$info.joins:=$info.joins+1
			End if 
		End if 
	End for each 
	For each ($join; $doctor.specialties)
		$jid:=$fmToID["s"+$join.specialtyFmId]
		If (Value type($jid)=Is longint)
			$entity:=ds.DoctorSpecialties.new()
			$entity.fmId:=$join.fmId
			$entity.doctorID:=$doc.ID
			$entity.specialtyID:=$jid
			If (Value type($join.acquiredOn)=Is text)
				If ($join.acquiredOn#"")
					$entity.acquiredOn:=Date($join.acquiredOn)
				End if 
			End if 
			If (Value type($join.acquiredOn)=Is date)
				$entity.acquiredOn:=$join.acquiredOn
			End if 
			$entity.note:=$join.note
			If ($entity.save().success)
				$info.joins:=$info.joins+1
			End if 
		End if 
	End for each 
	For each ($join; $doctor.societies)
		$jid:=$fmToID["c"+$join.societyFmId]
		If (Value type($jid)=Is longint)
			$entity:=ds.DoctorSocieties.new()
			$entity.fmId:=$join.fmId
			$entity.doctorID:=$doc.ID
			$entity.societyID:=$jid
			$entity.memberNumber:=$join.memberNumber
			$entity.note:=$join.note
			If ($entity.save().success)
				$info.joins:=$info.joins+1
			End if 
		End if 
	End for each 
End for each 

CreateSettings($data.settings)

If ($verbose)
	LOG EVENT(Into system standard outputs; "SeedData: "+String($info.doctors)+" doctors, "+String($info.departments)+" departments, "+String($info.specialties)+" specialties, "+String($info.societies)+" societies, "+String($info.joins)+" join rows")
End if 

return True
