ScriptName ARC_Vault:ARC_SQ_Eye_DoorLights Extends ObjectReference

Bool Property AlwaysRed Const Auto

Event OnLoad()
    if (AlwaysRed == true)
        PlayAnimation("Red")
    else
        if (self.GetOpenState() == 1) ; door open
            PlayAnimation("Red")
        elseif (self.GetOpenState() == 3) ; door closed
            PlayAnimation("Blue")
        endif  

        GotoState("DoorActive")
    endif
EndEvent

State DoorActive

    Event OnActivate(ObjectReference akActionRef) ; door is opening
        PlayAnimation("Orange")
    EndEvent

    Event OnOpen(ObjectReference akActionRef) ; door is open
        PlayAnimation("Red")
    EndEvent

    Event OnClose(ObjectReference akActionRef) ; door is closed
        PlayAnimation("Blue")
    EndEvent

EndState