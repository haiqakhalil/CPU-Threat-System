; ============================================================
; interpreter.asm - Module 5: fetch-decode-execute
; OWNER: Member A
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.code

;---------------------------------------------------------
; RunProgram                                  (Days 5-6)
; Runs a program from vPC = 0 until HLT or until
; ThreatDetect asks the simulation to stop.
; Receives : ESI = address of the first instruction record
; Returns  : EAX = 0 finished normally, 1 stopped by a threat
;---------------------------------------------------------
RunProgram PROC
    ; TODO Day 5
    xor  eax, eax
    ret
RunProgram ENDP

;---------------------------------------------------------
; StepInstruction                             (Day 5)
; Fetch, decode and execute ONE record, then update vPC and
; vInstrCount, then CALL ThreatDetect.
; Receives : ESI = address of the first instruction record
; Returns  : EAX = 0 keep going, 1 stop (HLT or threat)
;---------------------------------------------------------
StepInstruction PROC
    ; TODO Day 5
    xor  eax, eax
    ret
StepInstruction ENDP

END
