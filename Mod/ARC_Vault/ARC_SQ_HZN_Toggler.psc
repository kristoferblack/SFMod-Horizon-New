Scriptname ARC_Vault:ARC_SQ_HZN_Toggler extends ObjectReference Conditional
{Toggles between enabling and disabling linkedref}

Bool Property StartEnabled Const Auto

ObjectReference linkedref

bool isEnabled = false

Event OnLoad()
    IsEnabled = StartEnabled
	linkedref = GetLinkedRef()
EndEvent

Event onActivate(objectReference triggerRef)

	if(isEnabled)
		linkedref.disable()
		isEnabled = FALSE
	else
		linkedref.enable()
		isEnabled = TRUE
	endif

    BlockActivation(false, false)
EndEvent
 