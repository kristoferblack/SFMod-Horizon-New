Scriptname ARC_Vault:ARC_SQ_HZN_IDCardReader extends ObjectReference
{Script for ID Card Readers}

bool locked = true


Group RequiredProperties
    Key property IDCard Auto Const
    {The ID Card required by this card reader. If not present, all activations will fail.}
EndGroup

Group AutofillProperties CollapsedOnBase
    Message property IDCardReaderSuccessMessage Auto Const Mandatory
    Message property IDCardReaderFailMissingCardMessage Auto Const Mandatory
    Message property IDCardReaderFailMissingPrereqMessage Auto Const Mandatory
    Message property IDCardReaderNotRespondingMessage Auto Const Mandatory
EndGroup


Auto State WaitingForInit

    Event OnInit()
        BlockActivation()
        self.WaitFor3DLoad()
        GotoState("ReaderWaiting")
        OneKUtils.Trace(("OnInit Auto State"))
    EndEvent

    Event OnLoad()
        BlockActivation()
        GotoState("ReaderWaiting")
        OneKUtils.Trace("OnLoad Auto State")
    EndEvent

EndState


State ReaderWaiting

    Event OnActivate(ObjectReference akActionRef)
        OneKUtils.Trace(akActionRef)
        BlockActivation(true, false)
        
        If (IDCard == None || Game.GetPlayer().GetItemCount(IDCard) == 0) ; DENY - NO CARD
            ; PlayAnimation("StateD_Play")
            IDCardReaderFailMissingCardMessage.Show()
            OneKUtils.Trace("No card")
            return
        Else
            If (locked == true)
                PlayAnimationAndWait("StateA_Play", "Done")
                OneKUtils.Trace("Card success")
                HandleDoors()
                locked = false
            Else
                PlayAnimationAndWait("StateB_Play", "Done")
                HandleDoors()
                locked = true
            Endif

            Utility.Wait(2)
            BlockActivation(false, false)
        Endif

    EndEvent

EndState


Function HandleDoors()
    ObjectReference DoorToControl = self.GetLinkedRef()
    int openState = DoorToControl.GetOpenState()

    OneKUtils.Trace(openState + " OPEN STATE " + DoorToControl)

    Utility.Wait(1)

    If (openState == 1 || openState == 2) ; Door is open
        DoorToControl.SetOpen(false)
        DoorToControl.Lock()

    ElseIf (openState == 3 || openState == 4) ; Door is closed
        DoorToControl.Unlock()
        DoorToControl.SetOpen(true)
    Endif

EndFunction