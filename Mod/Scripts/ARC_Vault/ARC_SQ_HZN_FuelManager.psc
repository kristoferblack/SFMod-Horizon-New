ScriptName ARC_Vault:ARC_SQ_HZN_FuelManager extends ObjectReference

Keyword Property FuelContainerKeyword Mandatory Const Auto
Keyword Property FuelIndicatorLight Mandatory Const Auto
Keyword Property FuelCounter Mandatory Const Auto

Message Property Message_NotEnoughFuel Mandatory Const Auto
Message Property Message_FuelMechanicEnabled Mandatory Const Auto
Message Property Message_FuelMechanicDisabled Mandatory Const Auto

GlobalVariable Property IsFuelMechanicEnabled Auto Const Mandatory

Resource Property Helium3 Mandatory Const Auto

int RequiredFuelPerJump = 100

; Event OnInit()
;     Debug.Trace("============ HORIZON STATION - FUEL MANAGER SCRIPT INIT ===============")
;     self.SetFuelCounters()
; EndEvent

Event OnLoad()
    Debug.Trace("============ HORIZON STATION - FUEL MANAGER SCRIPT ONLOAD===============")
    self.SetFuelCounters()
EndEvent


Int Function GetCurrentFuel()
    ObjectReference FuelContainer = GetLinkedRef(FuelContainerKeyword)
    
    return FuelContainer.GetItemCount()
EndFunction


Bool Function HasEnoughFuel()
    bool FuelMechanicEnabled = IsFuelMechanicEnabled.GetValue() ;Global var that defines if the fuel mechanic is enabled.

    if (FuelMechanicEnabled == 1) ; If fuel mechanic enabled, go through checks to see if enough fuel to jump

        if (GetCurrentFuel() >= RequiredFuelPerJump)
            Debug.Trace("FUEL MANAGER - Has enough fuel - Jump proceeding...")
            return true

        Elseif (GetCurrentFuel() < RequiredFuelPerJump)
            Debug.Trace("FUEL MANAGER - Not enough fuel - Jump halted")
            Message_NotEnoughFuel.Show() ; Shows not enough fuel message to the player

            return false
        endif
    Else ; If not just return true and the station will jump
        return true
    endif
EndFunction


Function SetFuelCounters()
    ObjectReference FuelCounterObject = GetLinkedRef(FuelCounter)
    int CurrentFuel = self.GetCurrentFuel()

    Debug.Trace("Setting fuel counter to current fuel level -- " + CurrentFuel)
    FuelCounterObject.SetAnimationVariableFloat("CurrentPosition", (CurrentFuel as float / 1000))
EndFunction


Function SetFuelMechanicEnabled(bool enabled = true)
    if (enabled)
        GotoState("FuelMechanicEnabled")
    Else
        GotoState("FuelMechanicDisabled")
    Endif
EndFunction


Function StationJumped()
    ;fixes bug where fuel gets removed even if fuel mechanic not enabled
    if (IsFuelMechanicEnabled.GetValue() == 1)
        ObjectReference FuelContainer = GetLinkedRef(FuelContainerKeyword)

        FuelContainer.RemoveResources(Helium3, RequiredFuelPerJump, true)
        self.SetFuelCounters()
    endif
EndFunction


State FuelMechanicEnabled
    Event OnBeginState(string asOldState)
        ObjectReference FuelLights = GetLinkedRef(FuelIndicatorLight)

        IsFuelMechanicEnabled.SetValueInt(1)
        Message_FuelMechanicEnabled.Show()
        FuelLights.Enable()
    EndEvent
EndState 


State FuelMechanicDisabled
    Event OnBeginState(string asOldState)
        ObjectReference FuelLights = GetLinkedRef(FuelIndicatorLight)

        IsFuelMechanicEnabled.SetValueInt(0)
        Message_FuelMechanicDisabled.Show()
        FuelLights.Disable()
    EndEvent
EndState