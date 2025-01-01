ScriptName ONEK:PortalSwitchScript extends ObjectReference
{ This script lives on an activator ref - not pakins, not statics, not pivots}

Import ONEK

Keyword Property ARC_PortalSwitchKeyword Mandatory Const Auto
{ Keyword is applied to self, and used to find other switches }


float Property SearchRadius = 100.0 AutoReadOnly

Event OnInit()
    ; Add the keyword oninit for convenience
    self.AddKeyword(ARC_PortalSwitchKeyword)
EndEvent

Event OnLoad()
    ; really make sure we have that keyword lol
    self.AddKeyword(ARC_PortalSwitchKeyword)
EndEvent


bool activeState = false

Event OnActivate(ObjectReference akActionRef)
    BlockActivation(true,true)
    bool newState = !activeState
    ; Update self
    SetPortalState(newState)
    ; Update all others in background
    SetAllPortalStatesNoWait(newState)
    BlockActivation(false,false)
EndEvent

; Convenience function
Function SetAllPortalStatesNoWait(bool abActive)
{ "Instantly" update the state of all nearby switches with the keyword }
    Var[] args = new Var[2]
    args[0] = abActive
    args[1] = true
    CallFunctionNoWait("SetAllPortalStates", args)
EndFunction

Function SetAllPortalStates(bool abActive, bool abNoWait = false)
{ Sets the state of all portal switches with the keyword, optionally async }
    ObjectReference[] portalSwitches = FindAllReferencesWithKeyword(ARC_PortalSwitchKeyword, SearchRadius)
    int i = 0
    While (i < portalSwitches.Length)
        PortalSwitchScript thisSwitch = portalSwitches[i] as PortalSwitchScript
        if thisSwitch
            if thisSwitch != self
                ; Update the other switch
                if abNoWait
                    thisSwitch.SetPortalStateNoWait(abActive)
                Else
                    thisSwitch.SetPortalState(abActive)
                endif
                
                ; todo: remove this trace after done debugging
                OneKUtils.trace(self + " SetAllPortalStates: Processed switch " + thisSwitch + " at index " + i)
            else
                ; todo: remove trace and else after done debugging (normal occurance)
                OneKUtils.trace(self + " SetAllPortalStates skipping self at index " + i)
            endif
        else
            OneKUtils.trace(self + "ERROR: i: " + i + ", value: " + portalSwitches[i] + ", BASE FORM: " + portalSwitches[i].GetBaseObject() + " has keyword " + ARC_PortalSwitchKeyword + ", but no script!")
        Endif
        i+=1
    EndWhile
EndFunction

; Async convenience function
Function SetPortalStateNoWait(bool abActive)
{ Sets the state on my portal, returns without waiting for completion}
    Var[] args = new Var[1]
    args[0] = abActive
    CallFunctionNoWait("SetPortalState", args)
EndFunction


Function SetPortalState(bool abActive)
{ Set the state on my portal }
    ; IMPLEMENTATION GOES HERE
    activeState = abActive
EndFunction