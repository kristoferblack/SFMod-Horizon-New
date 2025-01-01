ScriptName ARC_Vault:ARC_SQ_HZN_AlarmSwitch Extends ObjectReference

ARC_Vault:ARC_SQ_HZN_DoorManager Property ARC_SQ_HZN_DoorManager Auto Const Mandatory

WwiseEvent Property AlarmSoundEvent Const Auto
{Alarm sound that should start playing when the alarm is turned on.}

bool bToggled = false

; Keyword Property PortalLinkRef Mandatory Const Auto

; ObjectReference statusLight
; bool panelActivated = false

; Event OnLoad()
; 	statusLight = self.GetLinkedRef()
; 	; statusLight.PlayAnimation("TurnOffFull")
; EndEvent

Event OnActivate(ObjectReference akActionRef)
    BlockActivation(true)

    if (bToggled == false)
        ARC_SQ_HZN_DoorManager.DoorsOpen(false)
        bToggled = true
        ; AlarmSoundEvent.Play(self)
        
    elseif (bToggled == true)
        ARC_SQ_HZN_DoorManager.DoorsOpen(true)
        bToggled = false
        ; AlarmSoundEvent.Play
    endif

    BlockActivation(false)
EndEvent