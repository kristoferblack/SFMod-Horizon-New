ScriptName ARC_Vault:ARC_SQ_HZN_Remote Extends ObjectReference

ARC_Vault:ARC_SQ_HZN_Follower Property ARC_SQ_HZN_Follower Auto Const Mandatory

Event OnRead()
    ARC_SQ_HZN_Follower.RemoteCall()
    Debug.Trace("Remote -- OnRead")
EndEvent

Event OnClose(ObjectReference akActionRef)
; nothing
EndEvent

