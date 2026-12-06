// Settings — system title and update log (FileMaker systemDefault).

If (FORM Event.code=On Load)
	var $settings : cs.SettingsEntity
	$settings:=CreateSettings(New object)
	Form.systemTitle:=$settings.systemTitle
	Form.logText:=$settings.updateLog
End if 
