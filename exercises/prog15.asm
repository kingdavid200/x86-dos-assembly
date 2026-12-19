TITLE prog15.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Display uppercase 'A'
    MOV AH, 02h
    MOV DL, 41h
    INT 21h

    ; Display lowercase 'a'
    MOV DL, 61h
    INT 21h


    MOV AH, 02h
    MOV DL, 42h
    INT 21h
    MOV DL, 62h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 43h
    INT 21h
    MOV DL, 63h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 44h
    INT 21h
    MOV DL, 64h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 45h
    INT 21h
    MOV DL, 65h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 46h
    INT 21h
    MOV DL, 66h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 47h
    INT 21h
    MOV DL, 67h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 48h
    INT 21h
    MOV DL, 68h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 49h
    INT 21h
    MOV DL, 69h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Ah
    INT 21h
    MOV DL, 6Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Bh
    INT 21h
    MOV DL, 6Bh
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Ch
    INT 21h
    MOV DL, 6Ch
    INT 21h


	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Dh
    INT 21h
    MOV DL, 6Dh
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Eh
    INT 21h
    MOV DL, 6Eh
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 4Fh
    INT 21h
    MOV DL, 6Fh
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 50h
    INT 21h
    MOV DL, 70h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 51h
    INT 21h
    MOV DL, 71h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 52h
    INT 21h
    MOV DL, 72h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 53h
    INT 21h
    MOV DL, 73h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 54h
    INT 21h
    MOV DL, 74h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 55h
    INT 21h
    MOV DL, 75h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 56h
    INT 21h
    MOV DL, 76h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 57h
    INT 21h
    MOV DL, 77h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 58h
    INT 21h
    MOV DL, 78h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 59h
    INT 21h
    MOV DL, 79h
    INT 21h

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 02h
    MOV DL, 5Ah
    INT 21h
    MOV DL, 7Ah
    INT 21h


    MOV AH, 4Ch
    INT 21h
END
