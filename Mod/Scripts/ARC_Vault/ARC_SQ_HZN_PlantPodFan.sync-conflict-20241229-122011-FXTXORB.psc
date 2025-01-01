ScriptName ARC_Vault:ARC_SQ_HZN_PlantPodFan Extends ObjectReference

Keyword Property LinkedAnimHelperKeyword Mandatory Const Auto
Keyword Property LinkedButtonKeyword Mandatory Const Auto
Keyword Property FanSpinCCWKeyword Mandatory Const Auto

ActorValue Property AnimGraphSpeedKeyword Mandatory Const Auto

Bool AnimationPlaying = false

Event OnInit()
    RegisterForRemoteEvent(self.GetLinkedRef(LinkedButtonKeyword), "OnActivate")
    ; ControlAnimation(true)
EndEvent

Event OnLoad()
    ControlAnimation(true)
EndEvent

Event OnUnload()
     ControlAnimation(false)
EndEvent

Function ControlAnimation(Bool akStart = true, String akEvent = "RotateCW_Loop")

    ObjectReference[] linkedAnimationHelpers = GetLinkedRefChain()

    Debug.Trace("How many helpers? --" + linkedAnimationHelpers.Length)

	int index = 0

	While (index < linkedAnimationHelpers.Length)
		ObjectReference item = linkedAnimationHelpers[index]

        Float SpinSpeed = (Utility.RandomFloat(0.5, 2.0))
        Float SpinPosition = (Utility.RandomFloat(0.30, 2.0))
        Int SpinDiceRoll = Game.GetDieRoll(1,2)

        Debug.Trace("This is helper #" + index + " ||-- Spin Speed -- "+ SpinSpeed + " -- Dice Roll: "+ SpinDiceRoll)

        if (akStart == true)
            if (SpinDiceRoll == 1) 
                item.SetAnimationVariableFloat("Position", SpinPosition)
                ; item.PlayAnimationAndWait("Rotate_Short", "done")
            Else
                item.SetAnimationVariableFloat("Speed", SpinSpeed)
                ; item.SetAnimationVariableFloat("Position", SpinPosition)
                item.PlayAnimation(akEvent)

                AnimationPlaying = true
            endif
        else
            ; item.SetAnimationVariableFloat("Position", SpinPosition)
            item.PlayAnimationAndWait("Rotate_Short", "done")
            AnimationPlaying = false
        endif


		index += 1
	EndWhile
EndFunction

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)
    if (AnimationPlaying == true) 
        AnimationPlaying = false
    elseif (AnimationPlaying == false)
        AnimationPlaying = true
    endif

    ControlAnimation(AnimationPlaying)

EndEvent