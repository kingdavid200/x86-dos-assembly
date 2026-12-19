TITLE project.asm
DOSSEG
.MODEL SMALL
.STACK 0100H

.DATA
    MESSAGE1 DB '          7P~                         $'
	MESSAGE2 DB '         :.YY     ??                  $'
	MESSAGE3 DB '         7JYY  ^:.55                  $'
	MESSAGE4 DB '          JP7  !5?5^......:77^        $'
	MESSAGE5 DB '          JY.  ?PY~::^^::...7PJ:      $'
	MESSAGE6 DB '.::    ~?!5J..J57^^~^^^^::...?PY:     $'
	MESSAGE7 DB 'YGP7   ^5P?5YJ7:::^^^^^^^^:..^5P7     $'
	MESSAGE8 DB '!??!~7??!5J5?:...^?~::^^^::::^5PY.    $'
	MESSAGE9 DB '.:^^~!?!!JJ?777:.:^^..:...:^^^YPP7    $'
	MESSAGE10 DB '  ^^^~JJJJJ?!~7?:.:.:::^~77:.  :~!:..:$'
	MESSAGE11 DB '     .:~7??7!~:^7JJJYYY55P5.      ....$'
	MESSAGE12 DB '        ^~~^^. .JPPP5PPPPP^           $'
	MESSAGE13 DB '        ~!?JJJ??PGGGGGGGGG^           $'
	MESSAGE14 DB '        JPPPPP?:^7J55PPPPP~    :!:    $'
	MESSAGE15 DB '       .^?77?J7~:....:::::^^:~?J?~.   $'
	MESSAGE16 DB '     ^7?JJ?JJJJY5YJJ?!!!!7?JJJ77~:    $'
	MESSAGE17 DB '     ~JY7!77?JJ?JJ?7~~JJJJJJJJ.       $'
	MESSAGE18 DB '      !YJ~~^.:^^:.::~?YJJJJJYJ.       $'
	MESSAGE19 DB '       ^JPGG~ .Y5PGBB#P?JJJJYY7:      $'
	MESSAGE20 DB '        .!J5^  ?5Y?!^^..~7??JJYY7^::  $'
	MESSAGE21 DB '           .               ..^7JYYPPJ $'
	MESSAGE22 DB '                               .^!J5P~$'
.CODE
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE1

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE2

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE3

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE4

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE5

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE6

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE7

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE8

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE9

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE10

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE11

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE12

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE13

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE14

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE15

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE16

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE17

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE18

	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE19
	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE20
	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE21
	;

	MOV AH, 09h
    INT 21h

	MOV DL, 0Ah
	MOV AH, 2
	INT 21h

	LEA DX, MESSAGE22







    ; Exit the program
    MOV AX, 4C00H
    INT 21H
END
