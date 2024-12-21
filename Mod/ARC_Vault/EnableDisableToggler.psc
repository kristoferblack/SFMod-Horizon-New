Scriptname ARC_Vault:EnableDisableToggler extends ObjectReference

{Controls a set of lights with a master enable parent
marker (EnableMarker) and a switch with this script
attached to turn on and off when the switch is activated}

ObjectReference Property EnableMarker auto
{The marker set as the enable parent of all the lights}

Event OnInit()

 If (EnableMarker.IsDisabled())
  GoToState("Off")
 Else
  GoToState("On")
 EndIf
EndEvent

State Off

 Event OnBeginState(string asOldState)
  EnableMarker.Disable()
 EndEvent

 Event OnActivate(ObjectReference akActionRef)
  GoToState("On")
 EndEvent
EndState

State On

 Event OnBeginState(string asOldState)
  EnableMarker.Enable()
 EndEvent

 Event OnActivate(ObjectReference akActionRef)
  GoToState("Off")
 EndEvent

EndState