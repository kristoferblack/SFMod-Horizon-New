Scriptname ARC_Vault:LightSwitch extends ObjectReference

{Controls a set of lights with a master enable parent
marker (EnableMarker) and a switch with this script
attached to turn on and off when the switch is activated}

ObjectReference Property EnableMarker auto
{The marker set as the enable parent of all the lights}

Bool Property NoWait Mandatory Const Auto
{Should the lights immedaitely disable or fade out -- Use true for immediate. Default = false}

Event OnInit()

 If (EnableMarker.IsDisabled())
  GoToState("LightsOff")
 Else
  GoToState("LightsOn")
 EndIf
EndEvent

State LightsOff

 Event OnBeginState(string asOldState)
    if (NoWait == true)
        Game.FadeOutGame(abFadingOut = true, abBlackFade = true, afSecsBeforeFade = 0, afFadeDuration = 1.0, abStayFaded = true)

        Utility.Wait(1)

        EnableMarker.DisableNoWait()
        
        Game.FadeOutGame(abFadingOut = false, abBlackFade = true, afSecsBeforeFade = 0, afFadeDuration = 1.0, abStayFaded = true)

    else
        EnableMarker.Disable()
    EndIf
 EndEvent

 Event OnActivate(ObjectReference akActionRef)
    GoToState("LightsOn")
 EndEvent

EndState

State LightsOn

 Event OnBeginState(string asOldState)
    if (NoWait == true)
        Game.FadeOutGame(abFadingOut = true, abBlackFade = true, afSecsBeforeFade = 0, afFadeDuration = 1.0, abStayFaded = true)

        Utility.Wait(1)
        
        EnableMarker.EnableNoWait()
        
        Game.FadeOutGame(abFadingOut = false, abBlackFade = true, afSecsBeforeFade = 0, afFadeDuration = 1.0, abStayFaded = true)


    else
        EnableMarker.Enable()
    EndIf
 EndEvent

 Event OnActivate(ObjectReference akActionRef)
  GoToState("LightsOff")
 EndEvent

EndState