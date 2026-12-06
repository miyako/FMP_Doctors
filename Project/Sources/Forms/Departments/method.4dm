// Departments — 診療科マスタ list + editor.

If (FORM Event.code=On Load)
	If ((Form.kind=Null) || (Form.kind=""))
		Form.kind:="departments"
		Form.dataClass:="Departments"
	End if 
	Masters_apply(Form)
End if 
