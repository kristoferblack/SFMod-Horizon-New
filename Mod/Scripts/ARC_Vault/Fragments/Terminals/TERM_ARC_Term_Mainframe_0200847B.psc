;BEGIN FRAGMENT CODE - Do not edit anything between this and the end comment
Scriptname ARC_Vault:Fragments:Terminals:TERM_ARC_Term_Mainframe_0200847B Extends TerminalMenu Hidden Const

;BEGIN FRAGMENT Fragment_TerminalMenu_01
Function Fragment_TerminalMenu_01(ObjectReference akTerminalRef)
;BEGIN CODE
FuelManager.SetFuelMechanicEnabled(true)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_TerminalMenu_02
Function Fragment_TerminalMenu_02(ObjectReference akTerminalRef)
;BEGIN CODE
FuelManager.SetFuelMechanicEnabled(false)
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_TerminalMenu_03
Function Fragment_TerminalMenu_03(ObjectReference akTerminalRef)
;BEGIN CODE
ARC_SQ_HZN_Main.ExecuteJump()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_TerminalMenu_04
Function Fragment_TerminalMenu_04(ObjectReference akTerminalRef)
;BEGIN CODE
StationFollowQuest.start()
;END CODE
EndFunction
;END FRAGMENT

;BEGIN FRAGMENT Fragment_TerminalMenu_05
Function Fragment_TerminalMenu_05(ObjectReference akTerminalRef)
;BEGIN CODE
StationFollowQuest.reset()
StationFollowQuest.stop()
;END CODE
EndFunction
;END FRAGMENT

;END FRAGMENT CODE - Do not edit anything between this and the begin comment

ARC_Vault:ARC_SQ_HZN_FuelManager Property FuelManager Auto Const Mandatory
ARC_Vault:ARC_SQ_HZN_Main Property ARC_SQ_HZN_Main Auto Const Mandatory
ARC_Vault:ARC_SQ_HZN_Station Property ARC_SQ_HZN_Station Auto Const Mandatory

Quest Property StationFollowQuest Mandatory Const Auto
