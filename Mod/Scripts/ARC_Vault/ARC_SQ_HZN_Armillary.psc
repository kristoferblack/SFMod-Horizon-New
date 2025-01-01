Scriptname ARC_Vault:ARC_SQ_HZN_Armillary extends ObjectReference
{Just a simple script that triggers animation states on object.}

Keyword Property LinkedObjectKeyword Auto Const Mandatory
{ Keyword to find linked destination ref }

Bool arcPlayerHasActivatedArmillary = false


Event OnLoad()
	if (self.WaitFor3DLoad())
		ObjectReference linkedTarget = GetLinkedRef(LinkedObjectKeyword)

		if (arcPlayerHasActivatedArmillary == true)
			ControlArmillary("Open")
		Else
			Debug.Trace("FALSE - player hasnt activated armillary")
			ControlArmillary("Close")
		endif
	Else
		Debug.Trace("[Armillary] 3D did not load in time")
	endif
EndEvent


Event OnActivate(ObjectReference akActionRef) 
	; Debug.Trace(arcPlayerHasActivatedArmillary)
	if (arcPlayerHasActivatedArmillary == false) 
		ControlArmillary("Activate")
		arcPlayerHasActivatedArmillary = true
	Else
		ControlArmillary("Close")
		arcPlayerHasActivatedArmillary = false
	EndIf
EndEvent


Function ControlArmillary(String akEvent = "Activate")
	ObjectReference linkedTarget = GetLinkedRef(LinkedObjectKeyword)
	linkedTarget.WaitFor3DLoad()
    linkedTarget.PlayAnimation(akEvent)
	; linkedTarget.BlockActivation(true, true)
EndFunction