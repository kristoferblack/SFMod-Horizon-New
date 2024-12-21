 ScriptName ARC_Vault:ARC_SQ_HZN_Mainframe extends ObjectReference

; ARC_Vault:ARC_SQ_HZN_FuelManager Property FuelManager Auto Const Mandatory

; IDCardReader Property IDCardReader1 Auto Const Mandatory
; IDCardReader Property IDCardReader2 Auto Const Mandatory

; ObjectReference Property FirstWindowShade Mandatory Const Auto

; GlobalVariable Property IsWindowShadeOverridden Auto Const Mandatory

; Event OnLoad()
;     RegisterForCustomEvent(IDCardReader1, "IDReaderActivatedSuccess")
;     RegisterForCustomEvent(IDCardReader2, "IDReaderActivatedSuccess")
; EndEvent

; Event IDCardReader.IDReaderActivatedSuccess(IDCardReader akSender, Var[] akParams)
;     Debug.Trace(akSender)
;     Debug.Trace("IDActivatedSuccess")

;     if (IsWindowShadeOverridden.GetValue() == 0) ; if user hasnt overridden default shade behavior
;         FirstWindowShade.Sen
;     Else
;     endif
; EndEvent

; ; Event LinkedIDCardReader1.GetRef().IDReaderActivatedSuccess(ObjectReference akSender, Var[] akParams)
; ;     Debug.Trace(akSender)
; ; EndEvent

; Function EnableFuel()
;     FuelManager.SetFuelMechanicEnabled(true)
; EndFunction

; Function SetWindowState(String akState = "open")
;     if (IsWindowShadeOverridden.GetValue() == 0 && akState == "open")
;         IsWindowShadeOverridden.SetValue(1)
;     Elseif (IsWindowShadeOverridden.GetValue() == 1 && akState == "close")
;         IsWindowShadeOverridden.SetValue(0)
;     EndIf
; EndFunction
