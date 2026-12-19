TITLE prog8b.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
    str1 db"x86 Assembly", 0AH, 0DH, "$"
	str2 db"DOS INT 21h demo$"
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Display the string
    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str1
    INT 21h

	; Display the string
    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str2
    INT 21h

    MOV AH, 4Ch          ; DOS function to exit the program
    INT 21h
END
