; ============================================================
; alu.asm - Module 3: ALU operations
; OWNER: Member A
;
; Contract for every operation:
;   Receives : EAX = first operand, EBX = second operand
;   Returns  : EAX = result, vZF / vCF / vSF updated from the
;              real hardware flags (captured with PUSHFD)
; Special cases (see CONVENTIONS.txt):
;   AluMul : EAX = low 32 bits, EDX = high 32 bits
;   AluDiv : EAX = quotient, EDX = remainder. If EBX = 0 the DIV
;            is NOT executed and vLastError = THREAT_DIV_ZERO.
;   AluCmp : only the flags change, EAX is left as it was.
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.code

AluAdd PROC
    ; TODO Day 3
    ret
AluAdd ENDP

AluSub PROC
    ; TODO Day 3
    ret
AluSub ENDP

AluAnd PROC
    ; TODO Day 3
    ret
AluAnd ENDP

AluOr PROC
    ; TODO Day 3
    ret
AluOr ENDP

AluXor PROC
    ; TODO Day 3
    ret
AluXor ENDP

AluMul PROC
    ; TODO Day 4
    ret
AluMul ENDP

AluDiv PROC
    ; TODO Day 4
    ret
AluDiv ENDP

AluCmp PROC
    ; TODO Day 4
    ret
AluCmp ENDP

END
