ScriptName ARC_Vault:ARC_SQ_HZN_Gravity Extends ObjectReference

Cell Property HorizonCell Mandatory Const Auto

Event OnLoad()
    BlockActivation(false, false)
    HorizonCell.SetGravityScale(1) 
EndEvent

Event OnActivate(ObjectReference akActionRef)
    ObjectReference PlayerRef = Game.GetPlayer()
    Float myGravity = PlayerRef.GetGravityScale()
    Debug.Trace(myGravity)

    if (myGravity == 0)
        HorizonCell.SetGravityScale(1.0)
        Debug.Trace("== 0 TRIGGER -- Current: " + myGravity)
    else 
        HorizonCell.SetGravityScale(0.0)
        ; HorizonCell.Reset()
        Debug.Trace("ELSE TRIGGER -- Current: " + myGravity)
    endif

    BlockActivation(false,false)
EndEvent