ScriptName ARC_Vault:ARC_SQ_HZN_Portal Extends ObjectReference

WwiseEvent Property WwiseEvent_PortalOpen Mandatory Const Auto

Event OnInit()

EndEvent

Event OnActivate(ObjectReference akActionRef)
	Actor Player = Game.GetPlayer()

	self.PlayAnimation("Play01")
	WwiseEvent_PortalOpen.Play(self)

	Utility.Wait(0.5)

	Game.PopPlayerTo(self.GetLinkedRef())

	self.PlayAnimation("Stop01")
EndEvent