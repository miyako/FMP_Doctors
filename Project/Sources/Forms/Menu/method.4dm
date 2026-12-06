// Menu — launcher (FileMaker opening screen of app0101).

Case of 
	: (FORM Event.code=On Load)
		var $settings : cs.SettingsEntity
		$settings:=CreateSettings(New object)
		Form.companyName:=$settings.systemTitle
		Form.appTitle:=$settings.systemTitle
End case 
