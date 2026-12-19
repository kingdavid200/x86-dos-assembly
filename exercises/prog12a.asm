TITLE prog12a.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 5  ; Set the loop count to 5
    MOV AH, 02h ; Set the print function
    MOV DL, 30h ; Start with '0' (ASCII code)

DisplayLoop:
    INT 21h     ; Display the character
    MOV DL, 35h ; Switch to '5' (ASCII code)
    INT 21h     ; Display the character

    MOV DL, 30h ; Switch back to '0' (ASCII code)
    LOOP DisplayLoop

    MOV AH, 4Ch
    INT 21h
END
