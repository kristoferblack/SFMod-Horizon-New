ScriptName ARC_Vault:ARC_SQ_HZN_Station extends SpaceshipReference

SQ_PlayerShipScript Property SQ_PlayerShip Auto Const Mandatory

ARC_Vault:ARC_SQ_HZN_Follower Property ARC_SQ_HZN_Follower Mandatory Const Auto

Event OnLoad()
    Debug.Trace("HZN_STATION -- ONLOAD")
EndEvent

Event OnUnload()
    Debug.Trace("HZN STATION -- ONUNLOAD")    
EndEvent

Function ListenForPlayerShip()
    RegisterForRemoteEvent(SQ_PlayerShip.HomeShip.GetShipRef(), "OnShipGravJump")
    Debug.Trace("[LISTEN] player ship listener event registered on ship: "+ SQ_PlayerShip.HomeShip.GetShipRef())
EndFunction

Function UnlistenForPlayerShip()
    UnregisterForRemoteEvent(SQ_PlayerShip.HomeShip.GetShipRef(), "OnShipGravJump")
    Debug.Trace("[UNLISTEN] player ship listener event unregistered on ship: "+ SQ_PlayerShip.HomeShip.GetShipRef())
EndFunction

Event SpaceshipReference.OnShipGravJump(SpaceshipReference akSender, Location aDestination, int aState)
    if (aState ==  2)
        Debug.Trace("Ship jumped completed event")
        if (akSender == SQ_PlayerShip.HomeShip.GetShipRef()) ; check if the sender ref is the players ship
            Debug.Trace("Ship grav jumped -- station coming")
            Utility.Wait(8)

            ARC_SQ_HZN_Follower.RemoteCall()
        Else
            OneKUtils.Trace("Ship jump but not player", 1)
        endif
    endif
EndEvent