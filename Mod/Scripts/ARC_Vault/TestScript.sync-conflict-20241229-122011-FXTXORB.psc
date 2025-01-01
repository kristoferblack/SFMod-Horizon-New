ScriptName ARC_Vault:TestScript Extends ObjectReference

ARC_Vault:ARC_SQ_HZN_JumpToSun Property ARC_SQ_HZN_JumpToSun Mandatory Const Auto

; Quest Property TimerQuest Mandatory Const Auto

Event OnInit()

    ; self.Activate()
EndEvent


Event OnActivate(ObjectReference akActionRef)
    ARC_SQ_HZN_JumpToSun.TestQuest()
    ; ARC_SQ_HZN_JumpToSun.TestQuest()
    OneKUtils.Trace("PUSH")
EndEvent