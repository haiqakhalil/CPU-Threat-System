; ============================================================
; cpu.asm - Module 1 (CPU Simulation) and Module 2 (Registers)
; OWNER: Member A
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.data
; ---- virtual CPU state (shared through shared.inc) ----------
vRegs        DWORD NUM_REGS DUP(0)    ; AX, BX, CX, DX
vPC          DWORD 0                  ; virtual program counter
vInstrCount  DWORD 0                  ; instructions executed
vZF          DWORD 0                  ; virtual zero flag
vCF          DWORD 0                  ; virtual carry flag
vSF          DWORD 0                  ; virtual sign flag
vLastOpcode  DWORD 0                  ; opcode of the last fetched instruction
vLastError   DWORD THREAT_NONE        ; set by ALU / interpreter, read by ThreatDetect

.code

;---------------------------------------------------------
; InitCPU
; Resets the whole virtual CPU to its power-on state.
; Receives : nothing
; Returns  : nothing (registers, PC, instruction counter,
;            flags and error records are all zero)
; Uses     : ECX = loop counter, ESI = register index
;---------------------------------------------------------
InitCPU PROC USES ecx esi
    mov  ecx, NUM_REGS          ; LOOP repeats ECX times
    mov  esi, 0                 ; index into vRegs
ClearRegs:
    mov  vRegs[esi*4], 0        ; indexed addressing: base + index*4
    inc  esi
    loop ClearRegs

    mov  vPC, 0
    mov  vInstrCount, 0
    mov  vZF, 0
    mov  vCF, 0
    mov  vSF, 0
    mov  vLastOpcode, 0
    mov  vLastError, THREAT_NONE
    ret
InitCPU ENDP

;---------------------------------------------------------
; ShowStatus                                  (Day 2)
; Displays registers (decimal / hex / binary), PC, flags
; and the instruction counter.
; Receives : nothing      Returns : nothing
;---------------------------------------------------------
ShowStatus PROC
    ; TODO Day 2
    ret
ShowStatus ENDP

;---------------------------------------------------------
; ReadReg                                     (Day 2)
; Receives : ECX = register index (REG_AX .. REG_DX)
; Returns  : EAX = value of that register
;---------------------------------------------------------
ReadReg PROC
    ; TODO Day 2
    ret
ReadReg ENDP

;---------------------------------------------------------
; WriteReg                                    (Day 2)
; Receives : ECX = register index, EAX = value to store
; Returns  : nothing
;---------------------------------------------------------
WriteReg PROC
    ; TODO Day 2
    ret
WriteReg ENDP

END
