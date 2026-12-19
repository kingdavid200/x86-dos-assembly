TITLE prog7b.asm
DOSSEG
.MODEL SMALL
.STACK 0100h
.DATA
.CODE
	MOV AX, @DATA
	MOV DS, AX
	 ; Display 'A'



	MOV AH, 02h ; function for character display
	MOV DL, 42h ; B
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 43h ; C
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 44h ; D
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 46h ; F
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 47h ; G
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 48h ; H
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 4Ah ; J
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 4Bh ; K
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 4Ch ; L
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 4Dh ; M
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 4Eh ; N
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 50h ; P
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 51h ; Q
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 52h ; R
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 53h ; S
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 54h ; T
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 56h ; V
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 57h ; W
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 58h ; X
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 59h ; Y
	INT 21h     ; Call DOS function

	MOV AH, 02h
	MOV DL, 5Ah ; Z
	INT 21h     ; Call DOS function

	MOV AX, 4C00h
	INT 21h
END
