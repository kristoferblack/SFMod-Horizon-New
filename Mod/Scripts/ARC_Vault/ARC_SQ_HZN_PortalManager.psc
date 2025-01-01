ScriptName ARC_Vault:ARC_SQ_HZN_PortalManager extends Quest

RefCollectionAlias Property PortalTogglers Mandatory Const Auto

Quest Property PortalManagerQuest Mandatory Const Auto

; CustomEvent ControlPortals
; CustomEvent PortalToggleAction

; bool isPortalEnabled = false

; ObjectReference StartPortal
; ObjectReference[] LinkedPortals
; ObjectReference[] LinkedTogglers

Event OnInit()
    ; if (!PortalManagerQuest.IsRunning())
    ;     PortalManagerQuest.reset()
    ;     PortalManagerQuest.start()
    ; endif

    if (PortalManagerQuest.IsRunning())
        PortalManagerQuest.stop()
        PortalManagerQuest.reset()
    endif
EndEvent

; Event OnInit()
;     OneKUtils.Trace("PortalManager quest init")
;     ; OneKUtils.Trace("How many togglers? B" + PortalTogglers.GetArray().length)
;     ; StartPortal = self.GetLinkedRef()
;     ; LinkedPortals = StartPortal.GetLinkedRefChain() as ObjectReference[]
;     ; LinkedTogglers = self.GetRefsLinkedToMe()

;     ; OneKUtils.Trace("Linked Toggers: " + LinkedTogglers.length)

;     ; int index = 0

;     ; While (index < LinkedTogglers.Length)
;     ;     ObjectReference toggler = LinkedTogglers[index]
        
;     ;     OneKUtils.Trace(index + " of " + LinkedTogglers.length + " -- "+ toggler)

;     ;     index += 1
;     ; EndWhile
; EndEvent

; Event ARC_Vault:ARC_SQ_HZN_PortalManager.PortalToggleAction(ARC_Vault:ARC_SQ_HZN_PortalManager akSender, var[] akParams)

;     ; String FirstParam = akParams[0]

;     ; OneKUtils.Trace(FirstParam)
;     PortalAction()
; EndEvent


; Function PortalAction(String akAction = "DisablePortal")
;     OneKUtils.Trace("PortalAction()")
;     ; StartPortal = self.GetLinkedRef(PortalChainKeyword) as ObjectReference
;     ; LinkedPortals = StartPortal.GetLinkedRefChain(PortalChainKeyword) as ObjectReference[]

;     ; OneKUtils.Trace("StartPortal -- " + StartPortal)
;     ; OneKUtils.Trace("LinkedPortals --" + LinkedPortals.length )

;     ; int index = 0

;     ; While (index < LinkedPortals.Length)
;     ;     ObjectReference portalToggler = LinkedPortals[index]
;     ;     OneKUtils.Trace("Portal Toggler Device -- " + portalToggler) 

;     ;     Var[] kargs = new Var[1]
;     ;     kArgs[0] = akAction

;     ;     SendCustomEvent("ControlPortals", kArgs)

;     ;     index + 1
;     ; EndWhile
; EndFunction

