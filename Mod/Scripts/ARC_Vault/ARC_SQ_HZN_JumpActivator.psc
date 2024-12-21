ScriptName ARC_Vault:ARC_SQ_HZN_JumpActivator Extends ObjectReference

ARC_Vault:ARC_SQ_HZN_Main Property ARC_SQ_HZN_Main Auto Const Mandatory

Event OnActivate(ObjectReference akActionRef)
    BlockActivation(true, true)
    ARC_SQ_HZN_Main.ExecuteJump()

    Utility.Wait(8)
    BlockActivation(false, false)
EndEvent