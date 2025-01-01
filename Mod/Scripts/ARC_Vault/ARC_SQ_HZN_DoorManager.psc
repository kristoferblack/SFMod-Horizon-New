ScriptName ARC_Vault:ARC_SQ_HZN_DoorManager extends Quest

RefCollectionAlias Property AllUnlockedDoors Mandatory Const Auto

bool activeState = false

Event OnInit()
    OneKUtils.Trace("[horzion] Door manager init")
    OneKUtils.Trace("Unlocked door count = " + AllUnlockedDoors.GetCount())
EndEvent

Event OnQuestInit()
    OneKUtils.Trace("Unlocked door count = " + AllUnlockedDoors.GetCount())
EndEvent

Function DoorsOpen(bool akAction = false)
    int count = AllUnlockedDoors.GetCount()
    int i = 0

    OneKUtils.Trace(count)

    While (i < count)
        ObjectReference theDoor = AllUnlockedDoors.GetAt(i)

        ; int doorState = theDoor.GetOpenState()

        if (akAction == false)
            theDoor.SetOpen(false)
            theDoor.Lock()
        elseif (akAction == true)
            theDoor.SetOpen(true)
            theDoor.Unlock()
        endif
        ; if (doorState == 1) 
        ;     theDoor.SetOpen(false)
        ;     theDoor.Lock()
        ; elseif (doorState == 3)

        ; endif

        ; ARC_Vault:ARC_SQ_HZN_PortalToggler togglerInner = theToggler.GetLinkedRef() as ARC_Vault:ARC_SQ_HZN_PortalToggler

        ; OneKUtils.Trace("Toggler" + theToggler) ; toggler packinARC_Vault:ARC_SQ_HZN_PortalToggler 

        ; if (togglerInner != self)
        ;     togglerInner.SyncPortalStatus(theToggler)
        ; endif
        
        bool newState = !activeState  

        i += 1
    EndWhile
EndFunction