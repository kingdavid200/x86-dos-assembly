TITLE prog5.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 10    ; Set the loop count to 10 (to display numbers 0 to 9)
	MOV DL, 30h      ; Initialize DL with '0'
DisplayLoop:
    MOV AH, 02h    ; Display a character
    INT 21h

    INC DL         ; Move to the next character ('1', '2', '3', ...)
    LOOP DisplayLoop

    MOV AH, 4Ch
    INT 21h
END
