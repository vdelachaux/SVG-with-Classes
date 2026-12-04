Class extends svg

property configuration : Object
property url
property area
property result:=""
property _configurationValid:=True:C214

Class constructor($qrText : Text; $options : Object)
	
	Super:C1705()
	
	$options:=$options || {}
	This:C1470.configuration:={\
		payload: $qrText; \
		errorCorrectionLevel: "M"; \
		cellSize: 4; \
		margin: 16}
	
	If ($options.cellSize#Null:C1517)
		
		var $cellSize : Real:=Num:C11($options.cellSize)
		If ($cellSize<1)\
			 || ($cellSize#Round:C94($cellSize; 0))
			
			This:C1470._pushError("cellSize must be a positive integer.")
			This:C1470._configurationValid:=False:C215
			
		Else 
			
			This:C1470.configuration.cellSize:=$cellSize
			This:C1470.configuration.margin:=This:C1470.configuration.cellSize*4
			
		End if 
		
	End if 
	
	If ($options.margin#Null:C1517)
		
		var $margin : Integer:=Num:C11($options.margin)
		If ($margin<This:C1470.configuration.cellSize*4)\
			 || ($margin#Round:C94($margin; 0))
			
			This:C1470._pushError("margin must be an integer of at least four modules.")
			This:C1470._configurationValid:=False:C215
			
		Else 
			
			This:C1470.configuration.margin:=$margin
			
		End if 
	End if 
	
	If ($options.errorCorrectionLevel#Null:C1517)
		
		This:C1470.configuration.errorCorrectionLevel:=$options.errorCorrectionLevel
		
	End if 
	
	If (Not:C34(["L"; "M"; "Q"; "H"].includes(This:C1470.configuration.errorCorrectionLevel)))
		
		This:C1470._pushError("errorCorrectionLevel must be L, M, Q or H.")
		This:C1470._configurationValid:=False:C215
		
	End if 
	
	If (This:C1470._configurationValid)
		
		This:C1470.generate()
		
	End if 
	
	//———————————————————————————————————————————————————————————
	// Generates the QR code as an SVG document.
Function generate() : cs:C1710.qrCode
	
	If (Not:C34(This:C1470._configurationValid))
		
		return This:C1470
		
	End if 
	
	This:C1470.newCanvas()
	This:C1470.result:=""
	
	var $templateFile:=File:C1566("/RESOURCES/qrCode/index.html")
	
	If (Not:C34($templateFile.exists))
		
		This:C1470._pushError("QR code resources are missing: "+$templateFile.path)
		return This:C1470
		
	End if 
	
	This:C1470.url:=$templateFile
	
	var $svgText : Text:=WA Run offscreen area:C1727(This:C1470)
	
	This:C1470.url:=Null:C1517
	This:C1470.area:=Null:C1517
	
	If (Length:C16($svgText)=0)
		
		This:C1470._pushError("The QR code generator returned an empty result.")
		
	Else 
		
		If (Position:C15("__QR_ERROR__"; $svgText)=1)
			
			This:C1470._pushError("QR code generation failed: "+Delete string:C232($svgText; 1; 12))
			
		Else 
			
			This:C1470.load($svgText)
			
		End if 
		
	End if 
	
	return This:C1470
	
	//———————————————————————————————————————————————————————————
Function onEvent
	
	Case of 
			
			//______________________________________________________
		: (FORM Event:C1606.code=On End URL Loading:K2:47)
			
			var $svgText : Text
			WA EXECUTE JAVASCRIPT FUNCTION:C1043(*; This:C1470.area; "getQRCodeSVG"; $svgText; This:C1470.configuration.payload; This:C1470.configuration.cellSize; This:C1470.configuration.margin; This:C1470.configuration.errorCorrectionLevel)
			
			This:C1470.result:=$svgText
			
			//______________________________________________________
	End case 
	