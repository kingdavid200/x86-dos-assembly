TITLE DAVIDH.asm
DOSSEG
.MODEL SMALL
.DATA
.CODE
	MOV AX, @DATA
	MOV DS, AX

	MOV AH, 02h
	MOV DL, 44h
	INT 21h

	MOV DL, 61h
    INT 21h

    MOV DL, 76h
    INT 21h

    MOV DL, 69h
    INT 21h

    MOV DL, 64h
    INT 21h

    MOV DL, 20h
    INT 21h

    MOV DL, 48h
    INT 21h

    MOV DL, 61h
    INT 21h

    MOV DL, 72h
    INT 21h

    MOV DL, 72h
    INT 21h

    MOV DL, 69h
    INT 21h

    MOV DL, 73h
    INT 21h

    MOV DL, 0Dh
    INT 21h

    MOV DL, 0Ah
    INT 21h

	MOV AX, 4C00h
	INT 21h
END
