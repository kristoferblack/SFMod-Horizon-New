;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname ARC_Vault:Fragments:Perks:PRKF_ARC_HZN_ItemLabelManage_02001DA9 Extends Perk Hidden Const

;BEGIN FRAGMENT Fragment_Entry_04
Function Fragment_Entry_04(ObjectReference akTargetRef, Actor akActor)
;BEGIN CODE
OneKUtils.Trace("TargetRef ---" + akTargetRef + "---" + akActor)
if (akTargetRef.IsLocked())
    akTargetRef.Unlock()
    OneKUtils.Trace("Unlock")
else
    akTargetRef.Lock()
    OneKUtils.Trace("Lock")
endif
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment
