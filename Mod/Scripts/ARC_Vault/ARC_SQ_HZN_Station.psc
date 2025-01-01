ScriptName ARC_Vault:ARC_SQ_HZN_Station extends SpaceshipReference

SQ_PlayerShipScript Property SQ_PlayerShip Auto Const Mandatory

ARC_Vault:ARC_SQ_HZN_Follower Property ARC_SQ_HZN_Follower Mandatory Const Auto

Event OnLoad()
    Debug.Trace("HZN_STATION -- ONLOAD")
    if (!self.IsEnabled() && !self.IsInSpace())
        ARC_SQ_HZN_Follower.RemoteCall()
    endif
EndEvent

Event OnUnload()
    Debug.Trace("HZN STATION -- ONUNLOAD")    
EndEvent

Event SpaceshipReference.OnShipGravJump(SpaceshipReference akSender, Location aDestination, int aState)
    if (aState ==  2)
        Debug.Trace("Ship jumped completed event")
        if (akSender == SQ_PlayerShip.HomeShip.GetShipRef()) ; check if the sender ref is the players ship
            Debug.Trace("[hzn] Player Ship grav jumped -- station coming in 8 seconds...")
            Utility.Wait(8)

            ; if (aDestination.hasKeyword(ARC_SQ_HZN_Follower.RemoteCall()))

            ARC_SQ_HZN_Follower.RemoteCall()
        Else
            Debug.Trace("[hzn] Ship jump but not player", 1)
        endif
    endif
EndEvent

Function ListenForPlayerShip()
    RegisterForRemoteEvent(SQ_PlayerShip.HomeShip.GetShipRef(), "OnShipGravJump")
    Debug.Trace("[LISTEN] player ship listener event registered on ship: "+ SQ_PlayerShip.HomeShip.GetShipRef())
EndFunction
 
Function UnlistenForPlayerShip() 
    UnregisterForRemoteEvent(SQ_PlayerShip.HomeShip.GetShipRef(), "OnShipGravJump")
    Debug.Trace("[UNLISTEN] player ship listener event unregistered on ship: "+ SQ_PlayerShip.HomeShip.GetShipRef())
EndFunction

Function ResetStation()
    self.PutPlayerInShip(SQ_PlayerShip.HomeShip.GetShipRef())
    Utility.Wait(1)
    self.reset()
    SQ_PlayerShip.HomeShip.GetRef()
    Debug.Trace(self)
    Debug.trace("[RESET] Station has been reset.")
EndFunction

; Puts player back on ship, commented out func to add the palyer to the pilot chair since we dont want that
; Thx to the VC community for this func
Function PutPlayerInShip(SpaceShipReference akShip)
    Actor player = Game.GetPlayer()
    Player.MoveTo(akShip)
    ; ObjectReference[] seats =  Player.FindAllReferencesWithKeyword( SpaceshipCockpitPilotSeat, 30.0)
    ; if seats.Length > 0
        ; Player.SnapIntoInteraction(seats[0])
    ; endif
EndFunction

; Function ControlShutters()
;     ; FindAllReferencesOfType(akObjectOrList, 500)
; EndFunction

; Function AssignCrewMember()
;     Actor[] CrewMembers = GetAllCrewMembers()
;     int count = 0
;     int i = 0

;     OneKUtils.Trace(AvailableCrewFaction.)

;     While (i < count)
;         Actor crewMember = CrewMembers[i]

;         OneKUtils.Trace("Crew member -- " + crewMember)

;         i += 1
;     EndWhile
    
;     ; self.AssignCrew(aCrewMember)
; EndFunction