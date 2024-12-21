ScriptName ARC_Vault:ARC_SQ_HZN_Main Extends Quest

Location[] MatchingLocations
Keyword[] LocationKeywords

LocationAlias Property Alias_TargetLocation Auto const mandatory
ReferenceAlias Property Alias_CreatedTargetMarker Auto const mandatory
ReferenceAlias Property Alias_StationShipRef Auto const mandatory   
ReferenceAlias Property Alias_InitialMapMarker Auto const mandatory   

SQ_PlayerShipScript Property SQ_PlayerShip Auto Const Mandatory

Keyword Property LocTypeMajorOrbital Auto Const Mandatory

ObjectReference Property LightMarker01 Mandatory Const Auto
ObjectReference Property LightMarker02 Mandatory Const Auto
ObjectReference Property Klaxon Mandatory Const Auto

ARC_Vault:ARC_SQ_HZN_Station Property HorizonStation Mandatory Const Auto
ARC_Vault:ARC_SQ_HZN_Jump Property JumpQuest auto Const Mandatory
ARC_Vault:ARC_SQ_HZN_FuelManager Property FuelManager Mandatory Const Auto

GlobalVariable Property IsFuelMechanicEnabled Auto Const Mandatory

VisualEffect Property StationGravJumpFX Auto Const mandatory

Location JumpLocation = None


Event OnInit()
    Debug.Trace("============ HORIZON STATION - MAIN SCRIPT INIT ===============")
    ; self.ListenForPlayerShip()
EndEvent

Event OnQuestInit()
    Debug.Trace("============ HORIZON STATION - MAIN SCRIPT QUEST INIT ===============")
    ; self.ListenForPlayerShip()
EndEvent

Location Function GetRandomJumpLocation()
    Keyword[] RequiredKeywords = new Keyword[1]
    
    RequiredKeywords[0] = LocTypeMajorOrbital

    MatchingLocations = Game.GetMatchingLocations(ParentLocation = None, WantedKeywords = RequiredKeywords, LimitOfLocationsToReturn = 1)
    
    return MatchingLocations[0]
EndFunction

Function ClearMarkers()
    ObjectReference createdMarker = Alias_CreatedTargetMarker.GetRef()

    createdMarker.EnableFastTravel(false)
    createdMarker.SetMarkerAllowGravJump(false)
    createdMarker.SetMarkerVisibleOnStarMap(false)
EndFunction

Function ExecuteJump(Location overrideLocation = None)

    if (FuelManager.HasEnoughFuel() == true) ; Has enough fuel
        Debug.Trace("Has enough fuel. Jumping!")


        if (overrideLocation != None)
            jumpLocation = overrideLocation
        else
            jumpLocation = self.GetRandomJumpLocation()

            if (JumpQuest.IsRunning())
                ClearMarkers()
                JumpQuest.Stop()
                JumpQuest.Reset()
            endif

            Alias_TargetLocation.ForceLocationTo(jumpLocation) 
        endif

        If (JumpQuest.Start() == true)
        
            Debug.Trace("JUMP QUEST -- STARTED")

            FuelManager.StationJumped()

            If (Alias_CreatedTargetMarker.GetRef().IsInSpace())

                LightMarker01.Disable()
                LightMarker02.Disable()
                Klaxon.Enable()

                Utility.Wait(1)

                SQ_PlayerShip.PlayerShip.GetShipRef().InstantUndock() 

                StationGravJumpFX.Play(Alias_StationShipRef.GetShipRef() as ObjectReference, -1.0, None) 
                SQ_PlayerShip.PlayerShip.GetShipRef().MoveTo(Alias_CreatedTargetMarker.GetRef(), afXOffset = -20000.0, afYOffset = -20000.0, afZOffset = -20000.0)

                Utility.Wait(8.0)

                ; Game.GetPlayer().GetCurrentShipRef().MoveNear(Alias_CreatedTargetMarker.GetRef(), positionVal= -2, distanceVal=2, facingVal=0) ; working code
                Alias_StationShipRef.GetShipRef().MoveTo(Alias_CreatedTargetMarker.GetRef(), afXOffset = 20000.0, afYOffset = 20000.0, afZOffset = 20000.0)
                StationGravJumpFX.Stop(Alias_StationShipRef.GetShipRef() as ObjectReference)

                Utility.Wait(1)

                SQ_PlayerShip.PlayerShip.GetShipRef().InstantDock(Alias_StationShipRef.GetShipRef() as ObjectReference)
                
                LightMarker01.Enable()
                LightMarker02.Enable()
                Klaxon.Disable()

                ; SQ_PlayerShip.PlayerShip.GetShipRef().Reset(Alias_StationShipRef.GetShipRef())
                ; JumpTimer.StartCountdown() ; this will be a separate module

                ; Debug.Trace("Remaining Time -- " + TimerQuest.GetQuestTimeRemaining())

                ; Debug.Trace("Current StationRef SHIP from Quest -- " + Alias_StationShipRef.GetShipRef())
                ; Debug.Trace("Player Current Ship Ref -- " + Game.GetPlayer().GetCurrentShipRef())
                ; Debug.Trace("Target Location -- " + Alias_TargetLocation.GetLocation())
                ; Debug.Trace("Current CreatedTargetMarker Location -- " + Alias_CreatedTargetMarker.GetRef().GetCurrentLocation())
                ; Debug.Trace("Current CreatedTargetMarker Planet -- " + Alias_CreatedTargetMarker.GetRef().GetCurrentPlanet())
                ; Debug.Trace("Current Player Planet -- " + Game.GetPlayer().GetCurrentPlanet())
            Endif

        Else
            Debug.Trace("JUMP QUEST -- DID NOT START", 2)
        Endif

    Else ; Not enough fuel
        Debug.Trace("Not enough fuel", 1)
    endif

EndFunction