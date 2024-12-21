Scriptname ARC_Vault:TriggerAnimation extends ObjectReference
{Just a simple script that triggers animation states on object.}

Keyword Property LinkedObjectKeyword Auto Const Mandatory
{ Keyword to find linked destination ref }

Event OnInit()
   	;Debug.Notification("script init")
EndEvent


Event OnActivate(ObjectReference akActionRef) 
	;Debug.Notification("test notification for activation")
   	ObjectReference linkedTarget = GetLinkedRef(LinkedObjectKeyword)
    	linkedTarget.PlayAnimation("Activate")

EndEvent