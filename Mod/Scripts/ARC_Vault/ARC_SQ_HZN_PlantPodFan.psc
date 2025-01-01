ScriptName ARC_Vault:ARC_SQ_HZN_PlantPodFan Extends ObjectReference

Keyword Property LinkedAnimHelperKeyword Mandatory Const Auto
Keyword Property LinkedButtonKeyword Mandatory Const Auto
Keyword Property FanSpinCCWKeyword Mandatory Const Auto

ActorValue Property AnimGraphSpeedKeyword Mandatory Const Auto

Bool AnimationPlaying = false
Bool InitalAnimationPlayed = false
Bool showDebug = false

Event OnLoad()
    RegisterForRemoteEvent(self.GetLinkedRef(LinkedButtonKeyword), "OnActivate")
    Int LinkedButtonState = GetLinkedRef(LinkedButtonKeyword).GetOpenState()
    
    if (LinkedButtonState == 1 || LinkedButtonState == 2)
        ControlAnimation(false)
    Else
        ControlAnimation(true)
    endif
EndEvent

Function ControlAnimation(Bool akStart = true, String akEvent = "RotateCW_Loop")
    ObjectReference[] linkedAnimationHelpers = GetLinkedRefChain()

    if (showDebug == true) 
        Debug.Trace("How many helpers? --" + linkedAnimationHelpers.Length)
    endif

	int index = 0

	While (index < linkedAnimationHelpers.Length)
		ObjectReference item = linkedAnimationHelpers[index]

        item.WaitFor3DLoad()

        Float SpinSpeed = (Utility.RandomFloat(0.5, 2.0))
        Float SpinPosition = (Utility.RandomFloat(0.2, 2.0))
        ; Int SpinDiceRoll = Game.GetDieRoll(1,2)

        if (showDebug == true) 
            Debug.Trace("This is helper #" + index + " ||-- Spin Speed -- "+ SpinSpeed)
        endif

        if (InitalAnimationPlayed == false) 
            item.PlayAnimation(akEvent)
            InitalAnimationPlayed = true
        endif

        if (akStart == true && AnimationPlaying == false)
            item.PlayAnimation(akEvent)
            item.SetAnimationVariableFloat("Speed", SpinSpeed)
            item.SetAnimationVariableFloat("Position", SpinPosition)
            AnimationPlaying = true
            
        else
            item.SetAnimationVariableFloat("Speed", 0)
            AnimationPlaying = false
        endif


		index += 1
	EndWhile
EndFunction

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)
    int switchStatus = akSender.GetOpenState()

    if (switchStatus == 1)
        ControlAnimation(false)
    Else
        ControlAnimation(true)
    endif 
EndEvent