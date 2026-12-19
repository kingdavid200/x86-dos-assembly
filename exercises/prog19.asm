TITLE prog19.asm
DOSSEG
.MODEL SMALL
.STACK 100H
.DATA
str1 db "ASSEMBLY$"
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Clear the screen
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0000H
    MOV DX, 184FH
    INT 10H

    ; Request for setting cursor
    MOV AH, 02H
    MOV BH, 00H ; Page number 0
    MOV DH, 0CH ; ROW = 12 in decimal
    MOV DL, 28H ; COL = 40 in decimal
    INT 10H ; Interrupt service

    MOV AH, 09h          ; DOS function to print a string
    MOV DX, OFFSET str1
    INT 21h


    MOV AX, 4C00H
    INT 21H
END
