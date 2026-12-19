TITLE prog14.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
str1 db "01$"
str2 db "02$"
str3 db "03$"
str4 db "04$"
str5 db "05$"
str6 db "06$"
str7 db "07$"
str8 db "08$"
str9 db "09$"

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
	MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str6
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str7
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str8
    INT 21h
    MOV AH, 09h
    MOV DX, OFFSET new_line
    INT 21h

    MOV AH, 09h
    MOV DX, OFFSET str9
    INT 21h

    MOV AH, 4Ch
    INT 21h
END
