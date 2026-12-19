TITLE prog9.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV DL, 30h      ; Initialize DL with '0'

Display0:
    MOV AH, 02h      ; Display a character
    INT 21h

    MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

    MOV DL, 31h      ; Set DL to '1'
    MOV AH, 02h      ; Display a character
    INT 21h

    MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

    MOV DL, 32h      ; Set DL to '2'
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 33h      ; Set DL to '3'
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 34h
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 35h
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 36h
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 37h
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

	MOV DL, 38h
    MOV AH, 02h      ; Display a character
    INT 21h

	MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h



    ; Repeat the above block of code for '3' to '9'

    MOV DL, 39h      ; Set DL to '9'
    MOV AH, 02h      ; Display a character
    INT 21h

    MOV DL, 0Dh      ; Load DL with the carriage return character (ASCII 13)
    MOV AH, 02h      ; Display the carriage return
    INT 21h

    MOV DL, 0Ah      ; Load DL with the line feed character (ASCII 10)
    MOV AH, 02h      ; Display the line feed
    INT 21h

ExitLoop:
    MOV AH, 4Ch
    INT 21h
END
