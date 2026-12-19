TITLE prog12b.asm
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

    ; Display 'D'
    MOV DL, 44h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'G'
    MOV DL, 47h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'J'
    MOV DL, 4Ah
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'M'
    MOV DL, 4Dh
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'P'
    MOV DL, 50h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'S'
    MOV DL, 53h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'V'
    MOV DL, 56h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display 'Y'
    MOV DL, 59h
    INT 21h

	; Display a new line (ASCII code 10)
    MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    ; Display '\'
    MOV DL, 5Ch
    INT 21h

    MOV AH, 4Ch
    INT 21h
END
