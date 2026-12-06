// DoctorsEntity — a doctor (FileMaker `会員` record).
//
// FileMaker kept 年齢 as a stored text field and the representative 診療科 as
// a pointer to one 会員診療科 join row; the port computes age from 生年月日
// and stores primaryDepartmentID directly on the doctor.

Class extends Entity

local Function get ageText() : Text
	If (This.birthDate=Null)
		return ""
	End if 
	var $today : Date
	var $birth : Date
	$today:=Current date
	$birth:=This.birthDate
	var $age : Integer
	$age:=Year of($today)-Year of($birth)
	If ((Month of($today)*100+Day of($today))<(Month of($birth)*100+Day of($birth)))
		$age:=$age-1
	End if 
	return String($age)

local Function get primaryDepartmentName() : Text
	If (This.primaryDepartment=Null)
		return ""
	End if 
	return NzText(This.primaryDepartment.code)+" "+NzText(This.primaryDepartment.name)

local Function get displayName() : Text
	return This.name
