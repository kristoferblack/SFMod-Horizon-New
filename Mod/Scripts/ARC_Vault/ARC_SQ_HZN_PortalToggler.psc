ScriptName ARC_Vault:ARC_SQ_HZN_PortalToggler extends ObjectReference

Keyword Property StatusLightLinkRef Mandatory Const Auto
Keyword Property PortalLinkRef Mandatory Const Auto
Keyword Property TogglerLinkedRef Mandatory Const Auto

WwiseEvent Property WwiseEvent_PortalOpen Mandatory Const Auto

RefCollectionAlias Property PortalTogglers Mandatory Const Auto


ObjectReference statusLight
ObjectReference portal
;ObjectReference StartToggler
;ObjectReference[] LinkedTogglers

bool activeState = false

Event OnLoad()
    statusLight = self.GetLinkedRef(StatusLightLinkRef)
    portal = self.GetLinkedRef(PortalLinkRef)

    SyncPortalLights()
EndEvent


Event OnActivate(ObjectReference akActionRef)

    ; SyncPortalStatus()
    ; PortalTogglers.RefillAlias()

    int count = PortalTogglers.GetCount()
    int i = 0

    OneKUtils.Trace(count)

    While (i < count)
        ObjectReference theToggler = PortalTogglers.GetAt(i)

        ARC_Vault:ARC_SQ_HZN_PortalToggler togglerInner = theToggler.GetLinkedRef() as ARC_Vault:ARC_SQ_HZN_PortalToggler

        OneKUtils.Trace("Toggler" + theToggler) ; toggler packinARC_Vault:ARC_SQ_HZN_PortalToggler 

        OneKUtils.Trace("Inner toggler --" + togglerInner) ; toggler button itself

        togglerInner.SyncPortalStatus(theToggler)
        
        bool newState = !activeState  

        i += 1
    EndWhile

EndEvent

; Event OnActivate(ObjectReference akActionRef)
;     bool newState = !activeState
;     ; Update self
;     SetPortalState(newState)
;     activeState = newState
;     ; Update all others in background
;     Var[] args = new Var[1]
;     args[0] = newState
;     CallFunctionNoWait("PropagatePortalState", args)
; EndEvent

; Function PropagatePortalState(bool abActive)
;     ;ARC_Vault:ARC_SQ_HZN_PortalToggler[] otherSomeKindaDoorsProbably = GetLinkedRefChain() as ARC_Vault:ARC_SQ_HZN_PortalToggler[]
;     ObjectReference[] otherSomeKindaDoorsProbably = GetLinkedRefChain(TogglerLinkedRef)
;     onekutils.trace(self + " PropagatePortalState abActive=" + abActive + " found " + otherSomeKindaDoorsProbably.Length + " others")
;     int i = 0
;     While (i < otherSomeKindaDoorsProbably.Length)
;         onekutils.trace(self + " PropagatePortalState processing index " + i + ": " + otherSomeKindaDoorsProbably[i])
;         if otherSomeKindaDoorsProbably[i] != self
;             ARC_Vault:ARC_SQ_HZN_PortalToggler theToggler = otherSomeKindaDoorsProbably[i] as ARC_Vault:ARC_SQ_HZN_PortalToggler
;             if theToggler
;                 theToggler.SetPortalState(abActive)
;             Else
;                 onekutils.trace(self + " PropagatePortalState: ERROR: " + otherSomeKindaDoorsProbably[i] + " is not an ARC_SQ_HZN_PortalToggler!")
;             endif
;         Else
;             onekutils.trace(self + " PropagatePortalState: Skipping SetPortalState on self")
;         EndIf
;         i+=1
;     EndWhile
;     onekutils.trace(self + " PropagatePortalState Complete")
; EndFunction

; Function SetPortalState(bool abActive)
;     SyncPortalStatus()
; EndFunction

; Sync portal enable/disable status
Function SyncPortalStatus(ObjectReference akSender)
    if (akSender != None)

        ObjectReference akSenderPortal = akSender.GetLinkedRef(PortalLinkRef) ; get the sender switches' portal 

        if (akSenderPortal.IsEnabled()) 
            DisablePortal(akSenderPortal)
        Else
            EnablePortal(akSenderPortal)
        endif
    Else
        ; statusLight.PlayAnimation("TurnOnPulse")
        OneKUtils.Trace("ERROR no PORTAL")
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


Function EnablePortal(ObjectReference akSender = None)
    if (akSender != None)
        OneKUtils.Trace("EnablePortal")
        statusLight.PlayAnimation("TurnOnPulse")
        statusLight.PlayAnimation("TurnColorGreen")
        Utility.Wait(0.5)
        akSender.Enable(true)
        WwiseEvent_PortalOpen.Play(GetLinkedRef(PortalLinkRef))
    Else
        OneKUtils.Trace("ERROR - No sender")
    endif
EndFunction


Function DisablePortal(ObjectReference akSender = None)
    if (akSender != None)
        statusLight.PlayAnimation("TurnColorRed")
        statusLight.PlayAnimation("TurnOnPulse")
        ; Utility.Wait(2)
        akSender.DisableNoWait()
        Utility.Wait(2)
        statusLight.PlayAnimation("TurnOnFull")
    Else
        OneKUtils.Trace("ERROR - No sender")
    endif
EndFunction