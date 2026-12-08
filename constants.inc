; ============================================================
; constants.inc - shared constants  (SINGLE SOURCE OF TRUTH)
; Included (through shared.inc) by every .asm file.
; Change this file only after agreeing with your teammate,
; because every module depends on these numbers.
; ============================================================
IFNDEF CONSTANTS_INC_LOADED
CONSTANTS_INC_LOADED EQU 1

; ---- virtual instruction opcodes ----------------------------
OP_MOV EQU 0
OP_ADD EQU 1
OP_SUB EQU 2
OP_MUL EQU 3
OP_DIV EQU 4
OP_CMP EQU 5
OP_AND EQU 6
OP_OR  EQU 7
OP_XOR EQU 8
OP_HLT EQU 9            ; any opcode above OP_HLT is an unknown opcode

; ---- virtual registers --------------------------------------
NUM_REGS EQU 4
REG_AX EQU 0
REG_BX EQU 1
REG_CX EQU 2
REG_DX EQU 3

; ---- source types (4th field of an instruction record) ------
SRC_IMM EQU 0           ; source field holds an immediate number
SRC_REG EQU 1           ; source field holds a register index

; ---- instruction record layout (4 DWORDs = 16 bytes) --------
; Fetch address = program base + vPC * INSTR_SIZE
FLD_OPCODE  EQU 0       ; byte offsets inside one record
FLD_DEST    EQU 4
FLD_SRC     EQU 8
FLD_SRCTYPE EQU 12
INSTR_SIZE  EQU 16

; ---- sizes and limits ---------------------------------------
MEMORY_SIZE  EQU 256    ; virtual memory in DWORDs (valid addresses 0..255)
MAX_INSTR    EQU 1000   ; resource-usage threshold (instructions per run)
REPEAT_LIMIT EQU 5      ; same instruction this many times in a row = suspicious
MAX_THREATS  EQU 50     ; capacity of the threat log
THREAT_ENTRY_SIZE EQU 12 ; bytes per log entry: instruction no., type, severity

; ---- severity levels ----------------------------------------
SEV_NONE   EQU 0
SEV_LOW    EQU 1
SEV_MEDIUM EQU 2
SEV_HIGH   EQU 3

; ---- threat types -------------------------------------------
; vLastError (set by ALU / interpreter) also uses these codes.
THREAT_NONE       EQU 0
THREAT_BAD_MEM    EQU 1
THREAT_BAD_OPCODE EQU 2
THREAT_DIV_ZERO   EQU 3
THREAT_RESOURCE   EQU 4
THREAT_REPEAT     EQU 5

ENDIF
