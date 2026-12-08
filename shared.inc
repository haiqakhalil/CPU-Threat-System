; ============================================================
; shared.inc - procedure prototypes and shared variables
; Every .asm file does:
;       INCLUDE Irvine32.inc
;       INCLUDE shared.inc
;
; PROTO  : declares a procedure so other files can CALL it
;          (the assembler adds the stdcall name decoration).
; EXTERNDEF : acts as PUBLIC in the file that defines the
;          variable and as EXTERN in every other file.
; ============================================================
IFNDEF SHARED_INC_LOADED
SHARED_INC_LOADED EQU 1

INCLUDE constants.inc

; ---- cpu.asm (Member A) -------------------------------------
InitCPU         PROTO
ShowStatus      PROTO
ReadReg         PROTO
WriteReg        PROTO

; ---- alu.asm (Member A) -------------------------------------
AluAdd          PROTO
AluSub          PROTO
AluMul          PROTO
AluDiv          PROTO
AluAnd          PROTO
AluOr           PROTO
AluXor          PROTO
AluCmp          PROTO

; ---- interpreter.asm (Member A) -----------------------------
RunProgram      PROTO
StepInstruction PROTO

; ---- memory.asm (Member B) ----------------------------------
MemInit         PROTO
MemRead         PROTO
MemWrite        PROTO
MemDump         PROTO

; ---- threat.asm (Member B) ----------------------------------
LogThreat       PROTO
ThreatDetect    PROTO
ThreatReset     PROTO

; ---- report.asm (Member B) ----------------------------------
ShowReport      PROTO
SaveReport      PROTO

; ---- shared variables: cpu.asm (Member A) -------------------
EXTERNDEF vRegs:DWORD           ; NUM_REGS DWORDs: AX, BX, CX, DX
EXTERNDEF vPC:DWORD             ; index of the next instruction record
EXTERNDEF vInstrCount:DWORD     ; instructions executed so far
EXTERNDEF vZF:DWORD             ; virtual zero flag  (0 or 1)
EXTERNDEF vCF:DWORD             ; virtual carry flag (0 or 1)
EXTERNDEF vSF:DWORD             ; virtual sign flag  (0 or 1)
EXTERNDEF vLastOpcode:DWORD     ; opcode of the instruction just fetched
EXTERNDEF vLastError:DWORD      ; THREAT_NONE or a THREAT_* code set by ALU/interpreter

; ---- shared variables: memory.asm (Member B) ----------------
EXTERNDEF vMemory:DWORD         ; MEMORY_SIZE DWORDs
EXTERNDEF vMemInvalid:DWORD     ; 1 if the last access was out of range
EXTERNDEF vLastAddr:DWORD       ; last address accessed

; ---- shared variables: threat.asm (Member B) ----------------
EXTERNDEF vThreatLog:DWORD      ; MAX_THREATS entries of 3 DWORDs
EXTERNDEF vThreatCount:DWORD    ; number of entries in the log
EXTERNDEF vHighestSev:DWORD     ; highest SEV_* seen so far

; ---- test programs: programs.asm ----------------------------
EXTERNDEF program1:DWORD        ; normal program from the project brief
EXTERNDEF program1Len:DWORD     ; number of instruction records in program1

ENDIF
