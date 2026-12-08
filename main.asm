; ============================================================
; main.asm - program entry
; Day 1: TEMPORARY test driver written by Member A.
; Member B replaces it with the real menu (Days 1, 7-8).
;
; What it checks:
;   1. all .asm files assemble and link together
;   2. InitCPU really clears the virtual CPU
;   3. procedures and variables are visible across files
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.data
msgTitle   BYTE "Intelligent CPU Threat Detection - Day 1 build check", 0
msgBefore  BYTE "Virtual CPU state BEFORE InitCPU (deliberately dirty):", 0
msgAfter   BYTE "Virtual CPU state AFTER InitCPU:", 0
msgPass    BYTE "[OK] InitCPU test PASSED: all virtual state is zero.", 0
msgFail    BYTE "[!!] InitCPU test FAILED: some state was not cleared.", 0
msgLink    BYTE "Cross-file link check:", 0

regNames   BYTE "AX", 0, "BX", 0, "CX", 0, "DX", 0   ; 3 bytes per name
msgEq      BYTE " = ", 0

msgPC      BYTE "  PC           = ", 0
msgCount   BYTE "  InstrCount   = ", 0
msgZF      BYTE "  ZF           = ", 0
msgCF      BYTE "  CF           = ", 0
msgSF      BYTE "  SF           = ", 0

msgThreat  BYTE "  ThreatDetect (threat.asm) returned EAX = ", 0
msgMemInv  BYTE "  vMemInvalid  (memory.asm) = ", 0
msgProgLen BYTE "  program1Len  (programs.asm) = ", 0

.code

;---------------------------------------------------------
; PrintLabelValue
; Prints a label, a number and a newline.
; Receives : EDX = address of the label string, EAX = number
;---------------------------------------------------------
PrintLabelValue PROC
    call WriteString
    call WriteDec
    call Crlf
    ret
PrintLabelValue ENDP

;---------------------------------------------------------
; DirtyCpu
; Fills the virtual CPU with non-zero values so that
; InitCPU has something to clear.
;---------------------------------------------------------
DirtyCpu PROC USES eax ecx esi
    mov  ecx, NUM_REGS
    mov  esi, 0
DirtyLoop:
    mov  eax, esi
    add  eax, 100               ; AX=100, BX=101, CX=102, DX=103
    mov  vRegs[esi*4], eax
    inc  esi
    loop DirtyLoop

    mov  vPC, 7
    mov  vInstrCount, 9
    mov  vZF, 1
    mov  vCF, 1
    mov  vSF, 1
    mov  vLastOpcode, OP_HLT
    mov  vLastError, THREAT_DIV_ZERO
    ret
DirtyCpu ENDP

;---------------------------------------------------------
; ShowState
; Prints the four registers, the PC, the instruction counter
; and the three flags in decimal.
;---------------------------------------------------------
ShowState PROC USES eax ecx edx esi
    mov  ecx, NUM_REGS
    mov  esi, 0
ShowLoop:
    mov  edx, OFFSET regNames   ; start of the name table
    mov  eax, esi
    imul eax, 3                 ; each name takes 3 bytes
    add  edx, eax               ; EDX -> name of register ESI
    call WriteString
    mov  edx, OFFSET msgEq
    call WriteString
    mov  eax, vRegs[esi*4]
    call WriteDec
    call Crlf
    inc  esi
    loop ShowLoop

    mov  edx, OFFSET msgPC
    mov  eax, vPC
    call PrintLabelValue
    mov  edx, OFFSET msgCount
    mov  eax, vInstrCount
    call PrintLabelValue
    mov  edx, OFFSET msgZF
    mov  eax, vZF
    call PrintLabelValue
    mov  edx, OFFSET msgCF
    mov  eax, vCF
    call PrintLabelValue
    mov  edx, OFFSET msgSF
    mov  eax, vSF
    call PrintLabelValue
    ret
ShowState ENDP

;---------------------------------------------------------
; IsCpuClear
; Receives : nothing
; Returns  : EAX = 1 if every piece of virtual CPU state is
;            zero, otherwise EAX = 0
;---------------------------------------------------------
IsCpuClear PROC USES ebx ecx esi
    mov  ebx, 0                 ; running sum of all state
    mov  ecx, NUM_REGS
    mov  esi, 0
SumLoop:
    add  ebx, vRegs[esi*4]
    inc  esi
    loop SumLoop

    add  ebx, vPC
    add  ebx, vInstrCount
    add  ebx, vZF
    add  ebx, vCF
    add  ebx, vSF
    add  ebx, vLastOpcode
    add  ebx, vLastError

    mov  eax, 0
    cmp  ebx, 0
    jne  NotClear
    mov  eax, 1
NotClear:
    ret
IsCpuClear ENDP

;---------------------------------------------------------
; main
;---------------------------------------------------------
main PROC
    call Clrscr
    mov  edx, OFFSET msgTitle
    call WriteString
    call Crlf
    call Crlf

    ; --- before ---
    call DirtyCpu
    mov  edx, OFFSET msgBefore
    call WriteString
    call Crlf
    call ShowState
    call Crlf

    ; --- the procedure under test (cpu.asm) ---
    call InitCPU

    ; --- after ---
    mov  edx, OFFSET msgAfter
    call WriteString
    call Crlf
    call ShowState
    call Crlf

    ; --- verdict (green = pass, red = fail) ---
    call IsCpuClear
    cmp  eax, 1
    jne  InitFailed
    mov  eax, lightGreen
    call SetTextColor
    mov  edx, OFFSET msgPass
    jmp  PrintVerdict
InitFailed:
    mov  eax, lightRed
    call SetTextColor
    mov  edx, OFFSET msgFail
PrintVerdict:
    call WriteString
    call Crlf
    mov  eax, white
    call SetTextColor
    call Crlf

    ; --- cross-file checks: call a procedure and read data from other files ---
    mov  edx, OFFSET msgLink
    call WriteString
    call Crlf

    call ThreatDetect           ; stub in threat.asm, must return 0
    mov  edx, OFFSET msgThreat
    call PrintLabelValue

    mov  eax, vMemInvalid       ; variable owned by memory.asm
    mov  edx, OFFSET msgMemInv
    call PrintLabelValue

    mov  eax, program1Len       ; variable owned by programs.asm (expect 5)
    mov  edx, OFFSET msgProgLen
    call PrintLabelValue
    call Crlf

    call WaitMsg
    exit
main ENDP

END main
