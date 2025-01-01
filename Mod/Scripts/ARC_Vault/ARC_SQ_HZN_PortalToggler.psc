ScriptName ARC_Vault:ARC_SQ_HZN_PortalToggler extends ObjectReference

Keyword Property StatusLightLinkRef Mandatory Const Auto
{ Link to status light activator }

Keyword Property PortalLinkRef Mandatory Const Auto
{ Link to actual portal activator }

Keyword Property TogglerButton Mandatory Const Auto
{ Link to the toggle button within the packin }

WwiseEvent Property WwiseEvent_PortalOpen Mandatory Const Auto
{ Sound that plays when the portal opens }

WwiseEvent Property WwiseEvent_SwitchActivate Mandatory Const Auto
{ Sound that plays when button is pushed }


ObjectReference statusLight
ObjectReference portal
ObjectReference toggleButton

bool activeState = false

Event OnInit()
    self.WaitFor3DLoad()
EndEvent

Event OnLoad()
    statusLight = self.GetLinkedRef(StatusLightLinkRef)
    portal = self.GetLinkedRef(PortalLinkRef)
    toggleButton = self.GetLinkedRef(TogglerButton)

    RegisterForRemoteEvent(toggleButton, "OnActivate")

    SyncPortalLightStatus()
EndEvent

Event OnUnload()
    UnregisterForRemoteEvent(toggleButton, "onActivate")
EndEvent

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)
    if (akSender == toggleButton)
        TogglePortal()
    else
        Debug.Trace("[ARC_HZN] PortalToggler - No match to button, this shouldnt happen", 2)
    endif
EndEvent

Function TogglePortal(bool akClose = false)
    WwiseEvent_SwitchActivate.Play(self)
    
    if (portal.IsEnabled() || akClose == true) ; trigger portal close instantly if called with akClose true param
        portal.DisableNoWait()
        activeState = false
    Elseif (portal.IsDisabled()) 
        portal.EnableNoWait(true)
        WwiseEvent_PortalOpen.Play(GetLinkedRef(PortalLinkRef))
        activeState = true
    endif

    SyncPortalLightStatus()
EndFunction

Function SyncPortalLightStatus()
    if (portal.IsEnabled())
        statusLight.PlayAnimation("TurnColorGreen")
        statusLight.PlayAnimation("TurnOnPulse")
        ; Utility.Wait(0.5)
    elseif (portal.IsDisabled())
        statusLight.PlayAnimation("TurnColorRed")
        statusLight.PlayAnimation("TurnOnFull")
        ; Utility.Wait(0.5)
    Else
        self.TogglePortal(true)
    endif
EndFunction


; this code makes it so that all the portals open and close when a control panel is used.
; decided against this in the release so that people can discover portals on their own
; also relies on a quest refalias which felt like too much.

; Event OnActivate(ObjectReference akActionRef)

;     SyncPortalStatus(self)
    ; BlockActivation(true, false)
    ; WwiseEvent_SwitchActivate.Play(self)

    ; SyncPortalStatus(self)

    ; int count = PortalTogglers.GetCount()
    ; int i = 0

    ; OneKUtils.Trace(count)

    ; While (i < count)
    ;     ObjectReference theToggler = PortalTogglers.GetAt(i)

    ;     ARC_Vault:ARC_SQ_HZN_PortalToggler togglerInner = theToggler.GetLinkedRef() as ARC_Vault:ARC_SQ_HZN_PortalToggler

    ;     OneKUtils.Trace("Toggler" + theToggler) ; toggler packinARC_Vault:ARC_SQ_HZN_PortalToggler 

    ;     if (togglerInner != self)
    ;         togglerInner.SyncPortalStatus(theToggler)
    ;     endif
        
    ;     bool newState = !activeState  

    ;     i += 1
    ; EndWhile

    ; BlockActivation(false,false)
; EndEvent