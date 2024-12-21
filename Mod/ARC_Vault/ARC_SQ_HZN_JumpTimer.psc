Scriptname ARC_Vault:ARC_SQ_HZN_JumpTimer extends ObjectReference

Quest Property TimerQuest Mandatory Const Auto

; bool isRunning = false

; Event OnLoad()
;     ; isRunning = true
;     ; SetAnimationVariableFloat("CurrentPosition", 0.024)
;     ; self.StartCountdown()
;     ; StartTimer(10.0)
;     ; Debug.Trace("Timer script load")
; EndEvent

; Event OnUnload()
;     isRunning = false  
;     Debug.Trace("Timer script unload")
; EndEvent

; Event OnTimer(int aiTimerID)
;     if (!isRunning)
;         Return
;     endif

;     float RemainingTime = TimerQuest.GetQuestTimeRemaining()


;     SetAnimationVariableFloat("CurrentPosition", (RemainingTime as float / 1000))

;     Debug.Trace("Remaining Quest Time -- " + (RemainingTime as float / 1000))
;     StartTimer(60.0)
; EndEvent

; Function StartCountdown()  
;     if (!TimerQuest.IsRunning())
;         TimerQuest.Reset()
;         TimerQuest.Start()
;     ElseIf (TimerQuest.IsRunning())
;         TimerQuest.Stop()
;         TimerQuest.Reset()
;         TimerQuest.Start()
;     endif

;     isRunning = true

;     StartTimer(60.0)

;     TimerQuest.StartQuestTimer()

;     Debug.Trace("StartQuestTimer() called")
; EndFunction

; Function StopQuestTimer()
;     TimerQuest.StopQuestTimer()
; EndFunction