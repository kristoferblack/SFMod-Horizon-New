ScriptName ARC_Vault:ARC_SQ_HZN_Medical Extends ObjectReference

Event OnActivate(ObjectReference akActionRef)
    Game.GetPlayer().ResetHealthAndLimbs()
EndEvent