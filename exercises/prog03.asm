TITLE prog3.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 10
    MOV AH, 02h
    MOV DL, 41h
DisplayLoop:
    INT 21h     ;
    LOOP DisplayLoop

    MOV AX, 4C00h
    INT 21h
END
