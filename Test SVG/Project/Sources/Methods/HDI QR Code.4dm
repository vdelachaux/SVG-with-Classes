//%attributes = {}
var $qr:=cs:C1710.svgx.qrCode.new("https://example.com/qr?message=Café"; {cellSize: 5; errorCorrectionLevel: "M"})

If ($qr.success)
	$qr.preview()
Else 
	ALERT:C80($qr.errors.join(Char:C13(13)))
End if
