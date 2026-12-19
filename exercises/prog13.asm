TITLE prog13.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
str1 db "*****$"
str2 db "****$"
str3 db "***$"
str4 db "**$"
str5 db "*$"
new_line db 0Ah, "$" ; New line character and a terminating '$'
.CODE
    MOV AX, @DATA
    MOV DS, AX

    ; Display the strings with new lines
    MOV AH, 09h
    MOV DX, OFFSET str1
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str2
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str3
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str4
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str5
    INT 21h

    MOV AH, 4Ch
    INT 21h
END
