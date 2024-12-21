ScriptName ARC_Vault:TestScript Extends ObjectReference

; Keyword Property PortalLinkRef Mandatory Const Auto

; ObjectReference statusLight
; bool panelActivated = false

; Event OnLoad()
; 	statusLight = self.GetLinkedRef()
; 	; statusLight.PlayAnimation("TurnOffFull")
; EndEvent

; Event OnActivate(ObjectReference akActionRef)

; 	if (panelActivated == true)
; 		statusLight.PlayAnimation("TurnColorRed")
; 		panelActivated = false
; 	Else
; 		statusLight.PlayAnimation("TurnColorYellow")
; 		panelActivated = true
; 	Endif

; EndEvent