TITLE prog18.asm
DOSSEG
.MODEL SMALL
.STACK 100H
.DATA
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

    ; Display the letter 'A'
    MOV AH, 02H
    MOV DL, 30h
    INT 21H

	MOV AH, 02H
    MOV DL, 31h
    INT 21H

	MOV AH, 02H
    MOV DL, 32h
    INT 21H


    MOV AH, 02H
    MOV DL, 33h
    INT 21H


    MOV AH, 02H
    MOV DL, 34h
    INT 21H


    MOV AH, 02H
    MOV DL, 35h
    INT 21H


    MOV AH, 02H
    MOV DL, 36h
    INT 21H


    MOV AH, 02H
    MOV DL, 37h
    INT 21H


    MOV AH, 02H
    MOV DL, 38h
    INT 21H


    MOV AH, 02H
    MOV DL, 39h
    INT 21H


    MOV AX, 4C00H
    INT 21H
END
