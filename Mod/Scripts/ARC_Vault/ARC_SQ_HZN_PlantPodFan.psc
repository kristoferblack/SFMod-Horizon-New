ScriptName ARC_Vault:ARC_SQ_HZN_PlantPodFan Extends ObjectReference

Keyword Property LinkedAnimHelperKeyword Mandatory Const Auto
Keyword Property LinkedButtonKeyword Mandatory Const Auto
Keyword Property FanSpinCCWKeyword Mandatory Const Auto

ActorValue Property AnimGraphSpeedKeyword Mandatory Const Auto

Bool AnimationPlaying = false
Bool InitalAnimationPlayed = false

Event OnLoad()
    RegisterForRemoteEvent(self.GetLinkedRef(LinkedButtonKeyword), "OnActivate")
    ControlAnimation(true)
EndEvent

Function ControlAnimation(Bool akStart = true, String akEvent = "RotateCW_Loop")
    ObjectReference[] linkedAnimationHelpers = GetLinkedRefChain()

    Debug.Trace("How many helpers? --" + linkedAnimationHelpers.Length)

	int index = 0

	While (index < linkedAnimationHelpers.Length)
		ObjectReference item = linkedAnimationHelpers[index]

        item.WaitFor3DLoad()

        Float SpinSpeed = (Utility.RandomFloat(0.5, 2.0))
        Float SpinPosition = (Utility.RandomFloat(0.2, 2.0))
        ; Int SpinDiceRoll = Game.GetDieRoll(1,2)

        Debug.Trace("This is helper #" + index + " ||-- Spin Speed -- "+ SpinSpeed)

        if (InitalAnimationPlayed == false) 
            item.PlayAnimation(akEvent)
            InitalAnimationPlayed = true
        endif

        if (akStart == true && AnimationPlaying == false)
            item.PlayAnimation(akEvent)
            ; if (SpinDiceRoll == 0) 
            ;     item.SetAnimationVariableFloat("Speed", 0)
            ;     item.SetAnimationVariableFloat("Position", SpinPosition)
                
            ; Else
                item.SetAnimationVariableFloat("Speed", SpinSpeed)
                item.SetAnimationVariableFloat("Position", SpinPosition)

            ; endif
            AnimationPlaying = true
            
        else
            item.SetAnimationVariableFloat("Speed", 0)
            AnimationPlaying = false
        endif


		index += 1
	EndWhile
EndFunction

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)
    OneKUtils.Trace("Switchy")
    int switchStatus = akSender.GetOpenState()

    if (switchStatus == 1)
        ControlAnimation(false)
    Else
        ControlAnimation(true)
    endif 
EndEvent