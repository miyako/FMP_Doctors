// DoctorSocietiesEntity — one 学会 row of a doctor (FileMaker 会員学会).

Class extends Entity

local Function get societyLabel() : Text
	If (This.society=Null)
		return ""
	End if 
	return NzText(This.society.societyNumber)+" "+NzText(This.society.name)
