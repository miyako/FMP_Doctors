// DoctorDepartmentsEntity — one 診療科 row of a doctor (FileMaker 会員診療科).
// The FileMaker layout showed the joined 診療科名 through a calculation field;
// here the relation is traversed on demand.

Class extends Entity

local Function get departmentLabel() : Text
	If (This.department=Null)
		return ""
	End if 
	return NzText(This.department.code)+" "+NzText(This.department.name)
