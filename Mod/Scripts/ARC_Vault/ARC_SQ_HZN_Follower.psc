Scriptname ARC_Vault:ARC_SQ_HZN_Follower extends Quest

ARC_Vault:ARC_SQ_HZN_Station Property Station Mandatory Const Auto

SQ_PlayerShipScript Property SQ_PlayerShip Auto Const Mandatory

ReferenceAlias Property Alias_StationShipRef Auto const mandatory   


Event OnQuestStarted()
    Debug.Trace("[FOLLOW QUEST STARTED]")
    Station.ListenForPlayerShip()
EndEvent

Event OnQuestShutdown()
    Debug.Trace("[FOLLOW QUEST ENDED]")
    Station.UnlistenForPlayerShip()
EndEvent

Function RemoteCall()
    Debug.Trace("RemoteCall() called")  
    SpaceshipReference currentPlayerShip = Game.GetPlayer().GetCurrentShipRef()
    
    if (currentPlayerShip.IsInSpace() && currentPlayerShip != Alias_StationShipRef.GetShipRef() && Alias_StationShipRef.GetShipRef().IsInSpace())
        Alias_StationShipRef.GetShipRef().Disable()
        Alias_StationShipRef.GetShipRef().MoveNear(currentPlayerShip, positionVal = 0, distanceVal = 0)
        Alias_StationShipRef.GetShipRef().EnableWithGravJump()

        Alias_StationShipRef.GetShipRef().GetLinkedRef().MoveNear(currentPlayerShip) 
    Elseif (!Alias_StationShipRef.GetShipRef().IsInSpace()) ; if station not in space, it has gone somewhere, reset it and respawn
        Debug.Trace("[HZN] Station not in space! Attempting to bring it back...")
        Alias_StationShipRef.GetShipRef().Reset()
        Alias_StationShipRef.GetShipRef().Disable()
        Alias_StationShipRef.GetShipRef().MoveNear(currentPlayerShip, positionVal = 0, distanceVal = 0)
        Alias_StationShipRef.GetShipRef().EnableWithGravJump()
    Else
        Debug.Trace("Unable to connect to station.")
    Endif
EndFunction