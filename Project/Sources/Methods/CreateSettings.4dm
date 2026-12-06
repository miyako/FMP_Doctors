// CreateSettings — returns the single Settings record (FileMaker
// systemDefault), creating it with the sample branding when it is missing.
//
// The port drops the container logo (unrecoverable) and keeps 更新ログ as an
// audit trail written by Settings_save.

#DECLARE($values : Object) : cs.SettingsEntity

var $settings : cs.SettingsEntity
$settings:=ds.Settings.all().first()
If ($settings=Null)
	$settings:=ds.Settings.new()
	$settings.systemTitle:="医師名簿管理"
	$settings.updateLog:="変更記録："+String(Current date; "yyyy/MM/dd")+" "+String(Current time; "HH:mm:ss")+" 初期設定 → "+$settings.systemTitle
	$settings.save()
End if 

If (Count parameters>0)
	If (Value type($values.systemTitle)=Is text)
		$settings.systemTitle:=$values.systemTitle
	End if 
	$settings.save()
End if 

return $settings
