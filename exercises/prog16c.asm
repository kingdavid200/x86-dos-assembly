TITLE prog16C.asm
DOSSEG
.MODEL SMALL
.STACK 100H
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 02h
    MOV CX, 0Ah

A:
    MOV DL, 41h
    INT 21h

    MOV BL, DL
    ADD DL, 1
    MOV DL, BL
    INC DL

    LOOP A

    MOV AH, 4Ch
    INT 21h
END
