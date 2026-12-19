TITLE prog4.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
     ; Display 'A'
    MOV AH, 02h
    MOV DL, 41h
    INT 21h

    ; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'U'
    MOV DL, 55h
    INT 21h

    MOV AH, 4Ch
    INT 21h
END
