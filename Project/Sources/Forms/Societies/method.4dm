// Societies — 学会マスタ list + editor.

If (FORM Event.code=On Load)
	If ((Form.kind=Null) || (Form.kind=""))
		Form.kind:="societies"
		Form.dataClass:="Societies"
	End if 
	Masters_apply(Form)
End if 
