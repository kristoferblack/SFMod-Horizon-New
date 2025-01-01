ScriptName ARC_Vault:ARC_SQ_HZN_PerkManager Extends Quest

Perk Property LabelManagerPerk Mandatory Const Auto

Event OnQuestInit()
    Actor Player = Game.GetPlayer()

    if (!Player.HasPerk(LabelManagerPerk))
        Player.AddPerk(LabelManagerPerk)
        OneKUtils.Trace("Perk added")

    else
        OneKUtils.Trace("Already has perk")
    endif
EndEvent