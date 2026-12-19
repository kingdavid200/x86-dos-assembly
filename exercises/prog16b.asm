TITLE prog16B.asm
DOSSEG
.MODEL SMALL
.STACK 100H
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

A:
    MOV AH, 02h
    MOV DL, 2Eh
    INT 21h

    ADD DL, 03h
    MOV DL, 3Ah
    INT 21h

    DEC DL
    LOOP A

    MOV AH, 4Ch
    INT 21h
END
