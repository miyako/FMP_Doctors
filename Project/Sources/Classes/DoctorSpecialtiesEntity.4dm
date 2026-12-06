// DoctorSpecialtiesEntity — one 専門医 row of a doctor (FileMaker 会員専門医).

Class extends Entity

local Function get specialtyLabel() : Text
	If (This.specialty=Null)
		return ""
	End if 
	var $label : Text
	var $baseArea : Text
	$baseArea:=NzText(This.specialty.baseArea)
	If ($baseArea="")
		$label:=NzText(This.specialty.areaType)+" "+NzText(This.specialty.name)
	Else 
		$label:=NzText(This.specialty.areaType)+" "+$baseArea+" "+NzText(This.specialty.name)
	End if 
	return $label

local Function get acquiredLabel() : Text
	If (This.acquiredOn=Null)
		return ""
	End if 
	return String(This.acquiredOn; "yyyy/MM/dd")
