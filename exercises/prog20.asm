TITLE prog20.asm
DOSSEG
.MODEL SMALL
.STACK 0100H
.DATA
    STR1 DB "NAME: David Harris ", 0AH, 0DH, "$"
    STR2 DB "SUBJECT: x86 Assembly language $"
    STR3 DB "DATE:11/06/2023 $"
    STR4 DB "ASSEMBLER: Turbo Assembler $"
    STR5 DB "PROGRAM ACTIVITY 20$"
    STR6 DB "GITHUB: kingdavid200 $"

.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Clear the screen
    MOV AX, 0600H
    MOV BH, 07H
    MOV CX, 0000H ; Clear screen
    MOV DX, 184FH
    INT 10H

    ; Set cursor position
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 00H ; ROW 0
    MOV DL, 00H ; COL 0
    INT 10H

    ; Display strings
    MOV AH, 09H
    MOV DX, OFFSET STR1
    INT 21H

    MOV AH, 09H
    MOV DX, OFFSET STR2
    INT 21H

    ; Set cursor position
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 00H ; ROW 0
    MOV DL, 32H ; COL 50
    INT 10H

    MOV AH, 09H
    MOV DX, OFFSET STR3
    INT 21H

    ; Set cursor position
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 01H ; ROW 1
    MOV DL, 32H ; COL 32
    INT 10H

    MOV AH, 09H
    MOV DX, OFFSET STR4
    INT 21H

    ; Set cursor position
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 0CH ; ROW 12
    MOV DL, 19H ; COL 25
    INT 10H

    MOV AH, 09H
    MOV DX, OFFSET STR5
    INT 21H

    ; Set cursor position
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 17H ; ROW 23
    MOV DL, 00H ; COL 0
    INT 10H

    MOV AH, 09H
    MOV DX, OFFSET STR6
    INT 21H

    MOV AX, 4C00H
    INT 21H
END
