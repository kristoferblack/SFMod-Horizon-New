Scriptname ARC_Vault:FakeAirlock extends ObjectReference
{ Just a simple script that controls airlock doors.}

Keyword Property LinkAirlockDoor1 Mandatory Const Auto
Keyword Property LinkAirlockDoor2 Mandatory Const Auto
Keyword Property LinkButton1 Mandatory Const Auto
Keyword Property LinkButton2 Mandatory Const Auto
Keyword Property LinkButtonInterior Mandatory Const Auto
Keyword Property LinkKlaxon Mandatory Const Auto

Function KlaxonControl(bool whatState)

	ObjectReference Klaxon = self.GetLinkedRef(LinkKlaxon)
	ObjectReference[] LinkedKlaxons = Klaxon.GetLinkedRefChain()

	if (whatState == 1) ;on
		Klaxon.EnableNoWait()
		Klaxon.EnableLinkChain()
		; Debug.Notification("klaxon enable")

	elseif (whatState == 0) ;off
		Klaxon.DisableNoWait()
		Klaxon.DisableLinkChain()
		; Debug.Notification("klaxon disable")

	EndIf



	; int index = 0
	; While (index < LinkedKlaxons.Length)
	; 	ObjectReference item = LinkedKlaxons[index]
	; 	; Debug.ConsoleEcho(item)

	; 	if (whatState == 1) ; on
	; 		Klaxon.EnableNoWait(false)
	; 		item.EnableNoWait(false) 

	; 	elseif (whatState == 0) ; off
	; 		Klaxon.DisableNoWait(false)
	; 		item.DisableNoWait(false)
	; 	endif

	; 	index += 1
	; EndWhile

; Function DoSomethingToLinkedRefChainReallySlowButFancy(ObjectReference akRef, Keyword akLinkKeyword - None)
;     ObjectReference myLinkedRef = akRef.GetLinkedRef(akLinkKeyword)
;     if myLinkedRef
;         debug.Notification("I am doing something to " + myLinkedRef)
;         ; YourCodeHere
;         DoSomethingToLinkedRefChainReallySlowButFancy(myLinkedRef)
;     endif
; EndFunction
	
EndFunction

Event OnInit()
	; Debug.ConsoleEcho("FAKE AIRLOCK script init")
EndEvent


Event OnLoad()
	KlaxonControl(0)
    RegisterForRemoteEvent(self.GetLinkedRef(LinkButton1), "OnActivate")
    RegisterForRemoteEvent(self.GetLinkedRef(LinkButton2), "OnActivate")
	RegisterForRemoteEvent(self.GetLinkedRef(LinkButtonInterior), "OnActivate")


	; Debug.Notification("FakeAirlock: script started")
	; Debug.Notification(self + " initialized. Button 1: " + self.GetLinkedRef(LinkButton1) + " and Button 2: " + self.GetLinkedRef(LinkButton2) + "Interior Button: " + self.GetLinkedRef(LinkButtonInterior))
	
EndEvent


Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)
	GotoState("busy")
	; Debug.Notification(akSender + "sent the command: " + akActionRef)

	ObjectReference Door1 = self.GetLinkedRef(LinkAirlockDoor1)
	ObjectReference Door2 = self.GetLinkedRef(LinkAirlockDoor2)


	if(Door1.GetOpenState() == 1 && Door2.GetOpenState() == 3) ; If first door is open, second is closed
		Door1.SetOpen(false) ; Set first door to closed
		Utility.Wait(3)
		Door2.SetOpen(true) ; Set second door to open

	elseif(Door1.GetOpenState() == 3 && Door2.GetOpenState() == 1)  ; If second door is open, first is closed
		Door2.SetOpen(false) ; Set second door to closed d

		Utility.Wait(3)
		Door1.SetOpen(true) ; Set first door to open

	else
		Door2.SetOpen(false) ; Set second door to closed 
		Utility.Wait(1)
		Door1.SetOpen(true) ; Set first door to open
	endif	

	Utility.Wait(5)

	GotoState("idle")
EndEvent

auto State idle

EndState


State busy
	Event OnBeginState(string asOldState)
		BlockActivation(true,true)
		KlaxonControl(1)
		
		; Debug.Notification("begin busy state")
	EndEvent

	Event OnEndState(string asNewState)
		BlockActivation(false,false)
		KlaxonControl(0)
		; Debug.Notification("end busy state")
	EndEvent

	Event OnActivate(ObjectReference akActionRef)
	; Do Nothing
	EndEvent
EndState