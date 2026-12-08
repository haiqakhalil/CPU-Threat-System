; ============================================================
; threat.asm - Module 6: threat detection engine and log
; OWNER: Member B
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.data
; Log entry = 3 DWORDs: instruction number, threat type, severity
vThreatLog    DWORD MAX_THREATS * 3 DUP(0)
vThreatCount  DWORD 0
vHighestSev   DWORD SEV_NONE

.code

;---------------------------------------------------------
; LogThreat                                   (Day 3)
; Receives : EAX = THREAT_* type, EBX = SEV_* severity
; Returns  : nothing (entry appended, vThreatCount and
;            vHighestSev updated)
;---------------------------------------------------------
LogThreat PROC
    ; TODO Day 3
    ret
LogThreat ENDP

;---------------------------------------------------------
; ThreatDetect                                (Days 4-5)
; Applies every rule to the shared variables after each
; instruction (vLastError, vLastOpcode, vMemInvalid,
; vInstrCount, ...).
; Receives : nothing
; Returns  : EAX = 1 if the simulation must stop, else 0
;---------------------------------------------------------
ThreatDetect PROC
    ; TODO Day 4
    xor  eax, eax               ; stub: never stop
    ret
ThreatDetect ENDP

;---------------------------------------------------------
; ThreatReset                                 (Day 3)
; Clears the log, vThreatCount and vHighestSev.
;---------------------------------------------------------
ThreatReset PROC
    ; TODO Day 3
    ret
ThreatReset ENDP

END
