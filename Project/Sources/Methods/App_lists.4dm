//%attributes = {"invisible":true}
// Value lists used by the ported layouts. FileMaker value lists are not
// extractable from the .fmp12; these are reconstructed from the data.
#DECLARE($name : Text) : Collection

Case of
	: ($name="genders")
		return ["男"; "女"; "その他"]
	: ($name="specialtyAreaTypes")
		return ["基本"; "サブ"]
End case
return []
