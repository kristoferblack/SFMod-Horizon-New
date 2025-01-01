ScriptName ARC_Vault:ARC_SQ_Eye_Remote Extends ObjectReference

ARC_Vault:ARC_SQ_Eye_Main Property ParentScript Auto Const Mandatory

; Event OnActivate(ObjectReference ActionRef)
; Debug.Notification("activate remote")
; 	If ActionRef == Game.GetPlayer()
;         ParentScript.RemoteCall()
;     Endif
; EndEvent

Event OnRead()
    ParentScript.RemoteCall()
    Debug.Trace("Remote -- OnRead")
EndEvent

Event OnClose(ObjectReference akActionRef)
; nothing
EndEvent
