ScriptName ARC_Vault:ARC_SQ_HZN_NavTable Extends ObjectReference

; Event OnInit()
;     Debug.Trace("INIT -- NavTable script")
;     ; RegisterForRemoteEvent(self, "OnStarmapTargetSelectEvent") 

;     ; RegisterForRemoteEvent(self, "OnPlanetSiteSelectEvent")

;     ; RegisterForStarmapTargetSelectEvent()


; EndEvent

; Event OnLoad()    
;     RegisterForRemoteEvent("OnStarmapTargetSelectEvent") 

;     RegisterForRemoteEvent("OnPlanetSiteSelectEvent")

;     Debug.Trace("NavTable - ONLOAD")
;     RegisterForStarmapTargetSelectEvent()
;     RegisterForPlanetSiteSelectEvent()
; EndEvent

Event OnActivate(ObjectReference akActionRef)
    Debug.Trace("Activated-- keme")
    ; Debug.Trace("Loaded nav table script")
    ; RegisterForRemoteEvent(Game.GetPlayer(), "OnStarmapTargetSelectEvent") 

    ; RegisterForRemoteEvent(Game.GetPlayer(), "OnPlanetSiteSelectEvent")

    ; RegisterForStarmapTargetSelectEvent()
    if Game.IsMenuControlsEnabled()
        Game.ShowGalaxyStarMapMenu()
    endif
EndEvent

; Event OnStarmapTargetSelectEvent(Location aSite)
;     Debug.Trace("Select Event")
;     Debug.Trace(aSite)
; EndEvent

; Event OnPlanetSiteSelectEvent(Location aSite)
;     Debug.Trace("Planet select event")
;     Debug.Trace(aSite)
; EndEvent