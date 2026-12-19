TITLE prog7a.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
	MOV AX, @DATA
	MOV DS, AX

     ; Display 'A'
    MOV AH, 02h
    MOV DL, 41h
    INT 21h

	.CODE
     ; Display 'E'
    MOV AH, 02h
    MOV DL, 45h
    INT 21h

	.CODE
     ; Display 'i'
    MOV AH, 02h
    MOV DL, 49h
    INT 21h

	.CODE
     ; Display 'o'
    MOV AH, 02h
    MOV DL, 4Fh
    INT 21h

	.CODE
     ; Display 'u'
    MOV AH, 02h
    MOV DL, 55h
    INT 21h

	MOV AX, 4C00h
	INT 21h
END
