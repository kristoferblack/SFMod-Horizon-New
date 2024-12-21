Scriptname ARC_Vault:TeleportActivatorScript extends ObjectReference
{ Teleports player to a keyword linked marker, returning to linked ref on activate }

Keyword Property TeleportLinkKeyword Auto Const Mandatory
{ Keyword to find linked destination ref }

ARC_Vault:TeleportQuestScript Property TeleportQuest auto Const Mandatory
{ Teleport manager quest }

bool Property GoBack = false auto const Mandatory
{ Teleport back }

; todo: add busy failsafe timer
State Busy
    Event OnBeginState(string asOldState)
        BlockActivation(true,true)
    EndEvent

    Event OnEndState(string asNewState)
        BlockActivation(false,false)
    EndEvent

    Event OnActivate(ObjectReference akActionRef)
        ; Do Nothing
    EndEvent
EndState

Event ObjectReference.OnActivate(ObjectReference akSender, ObjectReference akActionRef)

EndEvent

Event OnActivate(ObjectReference akActionRef)
    GotoState("Busy")
    ; May need to use event handler
    ;WaitForAnimationEvent("StateB_Idle")
    ; Resets the lever to the up state
    ; But really, who cares! lol
    ; todo find oout 
    PlayAnimation("StateA_Idle")

    If akActionRef == Game.GetPlayer()
        If GoBack
            TeleportBack()
        Else
            Teleport()
        EndIf
    Endif
    GotoState("")
EndEvent

Function Teleport()
    If TeleportQuest.IsRunning()
        Debug.Notification("Misconfig: teleport quest was already active (disable fast travel in target)")
        TeleportQuest.Alias_ReturnMarker.Clear()
        ; TeleportQuest.Alias_Ship.Clear()
        ; TeleportQuest.Alias_ShipReturnMarker.Clear()
    EndIf

    ; Todo: maybe flip this - anon linked ref should be destination, keyworded should be return?
    ObjectReference returnMarker = GetLinkedRef()

    ObjectReference targetMarker = GetLinkedRef(TeleportLinkKeyword)

    if returnMarker == None || targetMarker == none
        Debug.Notification(self + " Misconfig: Target or return link missing")
        return
    endif

    if TeleportQuest.Start() == false
        Debug.Notification("ERROR: Unable to start quest " + TeleportQuest)
        return
    EndIf
    ; Todo: evaluate if reserving the alias is really necessary (or even wise)
    ; Or if we should allow reserved aliases?
    ; The return marker should not be used for other things and needs to be persistent
    ; Todo: can I force it to persist?
    ; Todo: would it be better to simply create the marker at runtime?
    ; Would need offset ande angle params... yuck
    ; Could just place a temp (but persistent) duplicate in the same place as the xmarker

    ; Save the return marker
    TeleportQuest.Alias_ReturnMarker.ForceRefTo(returnMarker)

    ; Make sure the alias filled correctly (may be overkill)
    If TeleportQuest.Alias_ReturnMarker.GetRef() != returnMarker
        Debug.Notification("ERROR: Failed to fill return alias with " + returnMarker)
        TeleportQuest.stop()
        return
    EndIf

    ; SpaceshipReference myShip = GetCurrentShipRef()
    ; SQ_PlayerShipScript SQ_PlayerShip = Game.GetForm(0x000174a2) as SQ_PlayerShipScript

    ; If myShip
    ;     ;We're on a ship

    ;     if myShip.IsInSpace() || myShip.HasKeyword(SQ_PlayerShip.IsStarstation)
    ;         Debug.Notification("Note: Ship in space or station - no special handling: " + myShip)
    ;         ;For now, let's assume this is ok
    ;     Else
    ;         ; On a landed ship - teleporting in such a way this location / cell is unloaded means you can't go back
    ;         ; like a fast travel - todo: why does it work on-planet?
    ;         ; maybe it's a planet thing...
    ;         ; not sure why game.isownedship didn't work...
    ;         if SQ_PlayerShip.PlayerShips.Find(myShip) < 0
    ;             ; TODO: The issue is the moveto...
    ;             Debug.Notification("ERROR: Cannot teleport from within unowned, landed ships " + myShip)
    ;             TeleportQuest.stop()
    ;             return
    ;         EndIf
    ;         ObjectReference landingMarker = MyShip.GetLinkedRef(SQ_PlayerShip.LandingMarkerKeyword)
    ;         if landingMarker == none || landingMarker.IsDisabled()
    ;             ; todo: drop one, or just takeoff
    ;             Debug.Notification("ERROR: Current ship lacks an enabled landing marker " + myShip)
    ;             TeleportQuest.stop()
    ;             return
    ;         endif
    ;         Debug.Notification("Prep for return to landed Ship=" + myShip + ", ShipReturnMarker=" + landingMarker)
    ;         TeleportQuest.Alias_Ship.ForceRefTo(myShip)
    ;         TeleportQuest.Alias_ShipReturnMarker.ForceRefTo(landingMarker)
    ;         myShip.TakeOff()
    ;         ; todo: need to disable player controls
    ;     EndIf
    ; EndIf

    ; The hope is that this reduces the load screen (todo: see how nishina did it)
    targetMarker.PreloadTargetArea()

    ; Move out!
    ;Debug.Notification(self + " Teleporting to " + targetMarker + " with return to " + returnMarker)
    game.GetPlayer().MoveTo(targetMarker)
EndFunction


Function TeleportBack()
    ;todo: when stranded, find a fallback
    If TeleportQuest.IsRunning() == false
        Debug.Notification("ERROR: Quest inactive - you're stranded! " + TeleportQuest)
        return
    EndIf

    ObjectReference returnMarker = TeleportQuest.Alias_ReturnMarker.GetRef()
    If returnMarker == None
        Debug.Notification("ERROR: Quest returnMarker empty - you're stranded! " + TeleportQuest)
        TeleportQuest.stop()
        return
    EndIf


    ; SpaceshipReference myShip = TeleportQuest.Alias_Ship.GetShipRef()
    ; ObjectReference shipReturnMarker = TeleportQuest.Alias_ShipReturnMarker.GetRef()
    ; if myShip
    ;     SQ_PlayerShipScript SQ_PlayerShip = Game.GetForm(0x000174a2) as SQ_PlayerShipScript
    ;     ;Debug.RefInfo(myShip)
    ;     Debug.RefInfo(shipReturnMarker)
    ;     if shipReturnMarker
    ;         Debug.Notification("Ship " + myShip + " moving to marker " + shipReturnMarker)
	; ; ObjectReference markerRef = PlaceAtMe(ShipLandingMarker)
	; ; Frontier_ModularREF.MoveTo(markerRef)
	; ; Frontier_ModularREF.setlinkedref(markerRef, SpaceshipEnabledLandingLink)
	; ; Frontier_ModularREF.Enable()
	; ; SQ_PlayerShip.ResetHomeShip(Frontier_ModularREF as SpaceshipReference)


    ;         myShip.MoveTo(shipReturnMarker)
    ;         ; Make sure the ship is linked to the landing marker
    ;         myShip.SetLinkedRef(shipReturnMarker, SQ_PlayerShip.LandingMarkerKeyword)
    ;         ; This may handle it, if not try EnableWithLanding() and maybe skip moveto
    ;         myShip.Enable()
    ;         ;SQ_PlayerShip.ResetHomeShip(myShip)
    ;     Else
    ;         ; Todo: no need for stranding ever - use quickstart template
    ;         Debug.Notification("ERROR: Quest shipReturnMarker empty - you're stranded! " + TeleportQuest)
    ;         ; throw abend into a function
    ;         TeleportQuest.Alias_ReturnMarker.Clear()
    ;         ; TeleportQuest.Alias_Ship.Clear()
    ;         ; TeleportQuest.Alias_ShipReturnMarker.Clear()
    ;         TeleportQuest.stop()
    ;         return
    ;     endif
    ; endif

    ; try to reduce load screen
    ;returnMarker.PreloadTargetArea()
    ; Finally, move the player
    Game.GetPlayer().MoveTo(returnMarker)

    TeleportQuest.Alias_ReturnMarker.Clear()
    ; TeleportQuest.Alias_Ship.Clear()
    ; TeleportQuest.Alias_ShipReturnMarker.Clear()
    TeleportQuest.stop()
EndFunction
