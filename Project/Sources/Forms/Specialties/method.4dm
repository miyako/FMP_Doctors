// Specialties — 専門医マスタ list + editor.

If (FORM Event.code=On Load)
	If ((Form.kind=Null) || (Form.kind=""))
		Form.kind:="specialties"
		Form.dataClass:="Specialties"
	End if 
	Masters_apply(Form)
End if 
