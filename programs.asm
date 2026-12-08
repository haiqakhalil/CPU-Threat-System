; ============================================================
; programs.asm - encoded test programs
; Record format: opcode, destination, source, source type
; (Normal programs: Member A.  Malicious programs: Member B.)
; ============================================================
INCLUDE Irvine32.inc
INCLUDE shared.inc

.data
; ---- program1: the example from the project brief ----------
; MOV AX,10 / MOV BX,5 / ADD AX,BX / SUB AX,2 / HLT   -> AX = 13
program1  DWORD OP_MOV, REG_AX, 10,     SRC_IMM
          DWORD OP_MOV, REG_BX, 5,      SRC_IMM
          DWORD OP_ADD, REG_AX, REG_BX, SRC_REG
          DWORD OP_SUB, REG_AX, 2,      SRC_IMM
          DWORD OP_HLT, 0,      0,      0
program1Len DWORD ($ - program1) / INSTR_SIZE   ; = 5 records

; TODO Days 5-6 (A): more normal programs
; TODO Day 5   (B): malicious programs (bad address, bad opcode,
;                   divide by zero, repeated instruction)

END
