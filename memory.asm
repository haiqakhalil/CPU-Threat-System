; ============================================================
; memory.asm - Module 4: virtual memory
; OWNER: Member B
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.data
vMemory      DWORD MEMORY_SIZE DUP(0)   ; virtual memory
vMemInvalid  DWORD 0                    ; 1 if the last access was out of range
vLastAddr    DWORD 0                    ; last address accessed

.code

;---------------------------------------------------------
; MemInit                                     (Day 2)
; Clears vMemory, vMemInvalid and vLastAddr.
; Receives : nothing      Returns : nothing
;---------------------------------------------------------
MemInit PROC
    ; TODO Day 2
    ret
MemInit ENDP

;---------------------------------------------------------
; MemRead                                     (Day 2)
; Receives : EDX = address
; Returns  : EAX = value, vMemInvalid = 1 if the address was
;            out of range (then EAX = 0 and memory is untouched)
;---------------------------------------------------------
MemRead PROC
    ; TODO Day 2
    ret
MemRead ENDP

;---------------------------------------------------------
; MemWrite                                    (Day 2)
; Receives : EDX = address, EAX = value
; Returns  : vMemInvalid = 1 if the address was out of range
;            (then nothing is written)
;---------------------------------------------------------
MemWrite PROC
    ; TODO Day 2
    ret
MemWrite ENDP

;---------------------------------------------------------
; MemDump                                     (Day 2)
; Receives : ESI = first address, ECX = number of cells
; Returns  : nothing (prints the range)
;---------------------------------------------------------
MemDump PROC
    ; TODO Day 2
    ret
MemDump ENDP

END
