ScriptName ARC_Vault:ARC_SQ_HZN_PortalToggler Extends ObjectReference

Keyword Property StatusLightLinkRef Mandatory Const Auto
Keyword Property PortalLinkRef Mandatory Const Auto

WwiseEvent Property WwiseEvent_PortalOpen Mandatory Const Auto

ObjectReference statusLight
ObjectReference portal

Event OnLoad()
	statusLight = self.GetLinkedRef(StatusLightLinkRef)
    portal = self.GetLinkedRef(PortalLinkRef)

    SyncPortalLights()
EndEvent


Event OnActivate(ObjectReference akActionRef)
    SyncPortalStatus()
EndEvent


; Sync portal enable/disable status
Function SyncPortalStatus()
    if (portal != None)
        if (portal.IsEnabled())
            DisablePortal()
        Else
            EnablePortal()
        endif
    Else
        statusLight.PlayAnimation("TurnOnPulse")
    endif
EndFunction


; Sync portal lights to match portal state
Function SyncPortalLights()
    if (portal.IsEnabled())
        statusLight.PlayAnimation("TurnOnPulse")
        statusLight.PlayAnimation("TurnColorGreen")
    Else
        statusLight.PlayAnimation("TurnOnFull")
        statusLight.PlayAnimation("TurnColorRed")
    endif
EndFunction


Function DisablePortal()
    statusLight.PlayAnimation("TurnColorRed")
    statusLight.PlayAnimation("TurnOnPulse")
    Utility.Wait(2)
    portal.Disable()
    Utility.Wait(1)
    statusLight.PlayAnimation("TurnOnFull")
EndFunction


Function EnablePortal()
    statusLight.PlayAnimation("TurnOnPulse")
    statusLight.PlayAnimation("TurnColorGreen")
    Utility.Wait(0.5)
    portal.Enable(true)
    WwiseEvent_PortalOpen.Play(GetLinkedRef(PortalLinkRef))
EndFunction
