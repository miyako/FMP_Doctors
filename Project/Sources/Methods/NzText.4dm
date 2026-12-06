//%attributes = {"invisible":true}
// NzText — Null-safe Text coercion. String(Null) yields "null" in 4D, so
// labels built from optional master fields must go through this helper.
#DECLARE($v : Variant) : Text
If ($v=Null)
	return ""
End if 
return String($v)
