TITLE prog11.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
str1 db "Uppercase Letters: $"
str2 db "Lowercase Letters: $"
str3 db "Numbers: $"
str4 db "Special Characters: $"
.CODE
MOV AX, @DATA
MOV DS, AX

DisplayUppercase:
MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str1
    INT 21h
    ; Display uppercase alphabets (A-Z)
    MOV DL, 'A'
DisplayUppercaseLoop:
    MOV AH, 02h
    INT 21h

    INC DL
    CMP DL, 'Z'



    JG DisplayLowercase
    JMP DisplayUppercaseLoop



DisplayLowercase:
	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str2
    INT 21h

    ; Display lowercase alphabets (a-z)
    MOV DL, 'a'
DisplayLowercaseLoop:
    MOV AH, 02h
    INT 21h

    INC DL
    CMP DL, 'z'



    JG DisplayNumbers
    JMP DisplayLowercaseLoop


DisplayNumbers:
	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

	MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str3
    INT 21h

    ; Display numbers 0 to 9
    MOV DL, '0'
DisplayNumbersLoop:
    MOV AH, 02h
    INT 21h

    INC DL
    CMP DL, '9'



    JG DisplaySpecialChars
    JMP DisplayNumbersLoop



DisplaySpecialChars:
	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str4
    INT 21h

    ; Display special characters
    MOV DL, '!'
DisplaySpecialCharsLoop:
    MOV AH, 02h
    INT 21h

    INC DL
    CMP DL, '/'
    JG ExitProgram
    JMP DisplaySpecialCharsLoop

ExitProgram:
    MOV AH, 4Ch
    INT 21h
END
