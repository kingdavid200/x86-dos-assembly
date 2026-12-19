TITLE prog8a.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
    msg db "Hello World$"
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Display the string
    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET msg   ; DX points to the string
    INT 21h

    MOV AH, 4Ch          ; DOS function to exit the program
    INT 21h
END
