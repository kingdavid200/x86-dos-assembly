TITLE prog6.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 5        ; Set the loop count to 5 (to display numbers 0, 2, 4, 6, 8)
    MOV DL, 30h      ; Initialize DL with '0'

DisplayLoop:
    MOV AH, 02h      ; Display a character
    INT 21h

    ADD DL, 2        ; Move to the next even character ('2', '4', '6', '8', '0')
    LOOP DisplayLoop

    MOV AH, 4Ch
    INT 21h
END
