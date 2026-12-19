TITLE prog10.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Display uppercase alphabets (A-Z)
    MOV DL, 'A'
DisplayUppercaseLoop:
    MOV AH, 02h      ; Display a character
    INT 21h

    INC DL            ; Move to the next uppercase character
    CMP DL, 'Z'      ; Check if DL is 'Z'
    JG DisplayLowercase ; If DL is greater than 'Z', switch to lowercase
    JMP DisplayUppercaseLoop

	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h

DisplayLowercase:
	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h
    ; Display lowercase alphabets (a-z)
    MOV DL, 'a'
DisplayLowercaseLoop:
    MOV AH, 02h      ; Display a character
    INT 21h

    INC DL            ; Move to the next lowercase character
    CMP DL, 'z'      ; Check if DL is 'z'
    JG DisplayNumbers  ; If DL is greater than 'z', switch to numbers
    JMP DisplayLowercaseLoop



DisplayNumbers:
	MOV AH, 02h
    MOV DL, 0Ah
    INT 21h
    ; Display numbers 0 to 9
    MOV DL, '0'
DisplayNumbersLoop:
    MOV AH, 02h      ; Display a character
    INT 21h

    INC DL            ; Move to the next number
    CMP DL, '9'      ; Check if DL is '9'
    JG ExitProgram    ; If DL is greater than '9', exit the program
    JMP DisplayNumbersLoop

ExitProgram:
    MOV AH, 4Ch
    INT 21h
END
