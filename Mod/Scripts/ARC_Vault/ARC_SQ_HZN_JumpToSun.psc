ScriptName ARC_Vault:ARC_SQ_HZN_JumpToSun Extends Quest

ARC_Vault:ARC_SQ_HZN_Main Property ARC_SQ_HZN_Main Auto Const Mandatory

Quest Property JumpToSunQuest Mandatory Const Auto
LocationAlias Property SunLocation Mandatory Const Auto

Event OnInit()
    OneKUtils.Trace("============ HORIZON STATION - JUMP TO SUN SCRIPT INIT ===============")
EndEvent

Event OnQuestStarted()
    OneKUtils.Trace("SUN Quest started")

EndEvent

Event OnQuestInit()
    OneKUtils.Trace("SUN Quest Init")
EndEvent

; Function TestQuest()
    ; Location overrideLocation = ARC_SQ_HZN_Main.GetSunLocation()
    ; if (JumpToSunQuest.Start())
    ;     if (JumpToSunQuest.IsRunning())
    ;         JumpToSunQuest.Stop()
    ;         JumpToSunQuest.Reset()
    ;     endif

    ;     OneKUtils.Trace("Sun location --" + SunLocation.GetLocation())
    ; Else
    ;     OneKUtils.Trace("SUN Quest not started")

    ; endif
    ; ARC_SQ_Eye_Main.ExecuteJump(SunLocation.GetLocation() as Location)


    ; OneKUtils.Trace("TestQuest() Called")

    ; if (JumpToSunQuest.IsRunning())
    ;     JumpToSunQuest.Stop()
    ;     JumpToSunQuest.Reset()
    ; endif

    ; if (JumpToSunQuest.Start())
    ;     OneKUtils.Trace("Quest started")
    ;     OneKUtils.Trace(SunLocation)
    ; endif
    ; BlockActivation(true, true)
    ; ARC_SQ_Eye_Main.ExecuteJump()

    ; Utility.Wait(8)
    ; BlockActivation(false, false)

    ; OneKUtils.Trace(Game.GetPlayer().GetCurrentShipRef().GetCurrentPlanet())
; EndFunction 