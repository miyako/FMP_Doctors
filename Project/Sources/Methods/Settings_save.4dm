// Settings_save — persists the settings form and appends to 更新ログ only
// when the system title actually changed.

#DECLARE($form : Object) : Boolean

var $settings : cs.SettingsEntity
$settings:=ds.Settings.all().first()
If ($settings=Null)
	$form.status:="設定が見つかりません"
	return False
End if 

var $before : Text
$before:=$settings.systemTitle
$settings.systemTitle:=Form.systemTitle
If ($settings.systemTitle="")
	$settings.systemTitle:=$before
End if 
If ($settings.systemTitle#$before)
	$settings.updateLog:="変更記録："+String(Current date; "yyyy/MM/dd")+" "+String(Current time; "HH:mm:ss")+" システムタイトル "+$before+" → "+$settings.systemTitle+"\n"+$settings.updateLog
End if 
var $status : Object
$status:=$settings.save()
If ($status.success)
	$form.status:="保存しました"
	$form.logText:=$settings.updateLog
	return True
End if 
$form.status:="保存できませんでした"
return False
