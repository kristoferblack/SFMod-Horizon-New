ScriptName ARC_Vault:TestScript Extends ObjectReference

ARC_Vault:ARC_SQ_HZN_Station Property ARC_SQ_HZN_Station Auto Const Mandatory


; Keyword Property PortalLinkRef Mandatory Const Auto

; ObjectReference statusLight
; bool panelActivated = false

; Event OnLoad()
; 	statusLight = self.GetLinkedRef()
; 	; statusLight.PlayAnimation("TurnOffFull")
; EndEvent

Event OnActivate(ObjectReference akActionRef)
    ARC_SQ_HZN_Station.AssignCrewMember()

EndEvent