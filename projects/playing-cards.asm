TITLE CARDS.asm
DOSSEG
.MODEL SMALL
.STACK 0100H
.DATA
.CODE
	MOV AX, @DATA
	MOV DS, AX

	; clear screen & change bg color
	MOV AX, 0600H
	MOV BH, 1FH
	MOV CX, 0000H
	MOV DX, 184FH
	INT 10H

	; turn-off blinking attribute
    MOV AX, 1003h
    MOV BL, 00
    INT 10h




	;top-left corner ┌
	MOV AH, 02H   ; set cursor
	MOV BH, 00H   ; page (always ZERO)
	MOV DH, 0     ; row = 0
	MOV DL, 0     ; col = 0
	INT 10H

	; top-left corner ┌
	MOV AH, 02H   ; AH = 2 (DOS function to display character)
	MOV DL, 0DAH  ; character
	INT 21H       ; Call DOS function

	;  topline ─
	MOV AH, 02H
	MOV CX, 78
	window_topline:
		MOV DL, 0C4H
		INT 21H
		LOOP window_topline

	;top-right corner ┐
	MOV AH, 02H
	MOV DL, 0BFH
	INT 21H

	; leftline │
	MOV AH, 02H
	MOV CX, 22
	MOV BL, 1 ;ROW
	window_leftline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 0 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP window_leftline


	; rightline │
	MOV AH, 02H
	MOV CX, 22
	MOV BL, 1 ;ROW
	window_rightline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 79 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP window_rightline

	; bottom-left corner └
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 23
	MOV DL, 0
	INT 10H

	; bottom-left corner └
	MOV AH, 02H
	MOV DL, 0C0H
	INT 21H

	; bottomline ─
	MOV DL, 0C4H
	MOV CX, 78
	window_bottomline:
		INT 21H
		LOOP window_bottomline

	; bottom-right corner ┘
	MOV AH, 02H
	MOV DL, 0D9H
	INT 21H




	;;;;;; ♥ Heart Card ♥ ;;;;;;

	; white shade red text
	MOV AX, 0600H
	MOV BH, 0F4H
	MOV CX, 0221H
	MOV DX, 0A2DH
	INT 10H

	; ♥ heart A position : top-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 3
	MOV DL, 35
	INT 10H

	; ♥ heart display A : top-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♥ heart A position : bottom-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 9
	MOV DL, 43
	INT 10H

	; ♥ heart display A : bottom-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♥ heart symbol position : ♥
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 6
	MOV DL, 39
	INT 10H

	; ♥ heart display symbol : ♥
	MOV AH, 02H
	MOV DL, 03H
	INT 21H



	; top-left corner ┌
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 2
	MOV DL, 33
	INT 10H

	; top-left corner ┌
	MOV AH, 02H
	MOV DL, 0DAH
	INT 21H

	;topline ─
	MOV DL, 0C4H
	MOV CX, 11
	heart_topline:
		INT 21H
		LOOP heart_topline

	; top-right corner ┐
	MOV AH, 02H
	MOV DL, 0BFH
	INT 21H

	; leftline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 3 ;ROW
	heart_leftline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 33 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP heart_leftline


	; rightline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 3 ;ROW
	heart_rightline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 45 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP heart_rightline

	;  bottom-left corner └
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 10
	MOV DL, 33
	INT 10H

	; bottom-left corner └
	MOV AH, 02H
	MOV DL, 0C0H
	INT 21H

	;  bottomline ─
	MOV DL, 0C4H
	MOV CX, 11
	heart_bottomline:
		INT 21H
		LOOP heart_bottomline

	;  bottom-right corner ┘
	MOV AH, 02H
	MOV DL, 0D9H
	INT 21H


	;;;;;; ◆ Diamond Card ◆ ;;;;;;

	; white shade red text
	MOV AX, 0600H
	MOV BH, 0F4H
	MOV CX, 0712H
	MOV DX, 0F1EH
	INT 10H

	; ◆ diamond A position : top-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 8
	MOV DL, 20
	INT 10H

	; ◆ diamond display A : top-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ◆ diamond A position : bottom-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 14
	MOV DL, 28
	INT 10H

	; ◆ diamond display A : bottom-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ◆ diamond symbol position : ◆
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 11
	MOV DL, 24
	INT 10H

	; ◆ diamond display symbol : ◆
	MOV AH, 02H
	MOV DL, 04H
	INT 21H

	;  top-left corner ┌
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 7
	MOV DL, 18
	INT 10H

	;  top-left corner ┌
	MOV AH, 02H
	MOV DL, 0DAH
	INT 21H

	; topline ─
	MOV DL, 0C4H
	MOV CX, 11
	diamond_topline:
		INT 21H
		LOOP diamond_topline

	; top-right corner ┐
	MOV AH, 02H
	MOV DL, 0BFH
	INT 21H

	; leftline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 8 ;ROW
	diamond_leftline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 18 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP diamond_leftline


	; ◆ display diamond border : rightline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 8 ;ROW
	diamond_rightline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 30 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP diamond_rightline

	; ◆ diamond border position : bottom-left corner └
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 15
	MOV DL, 18
	INT 10H

	; ◆ display diamond border : bottom-left corner └
	MOV AH, 02H
	MOV DL, 0C0H
	INT 21H

	; ◆ display diamond border : bottomline ─
	MOV DL, 0C4H
	MOV CX, 11
	diamond_bottomline:
		INT 21H
		LOOP diamond_bottomline

	; ◆ display diamond border : bottom-right corner ┘
	MOV AH, 02H
	MOV DL, 0D9H
	INT 21H



	;;;;;; ♣ Club Card ♣ ;;;;;;

	; white shade black text
	MOV AX, 0600H
	MOV BH, 0F0H
	MOV CX, 0730H
	MOV DX, 0F3CH
	INT 10H

	; ♣ club A position : top-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 8
	MOV DL, 50
	INT 10H

	; ♣ club display A : top-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♣ club A position : bottom-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 14
	MOV DL, 58
	INT 10H

	; ♣ club display A : bottom-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♣ club symbol position : ♣
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 11
	MOV DL, 54
	INT 10H

	; ♣ club display symbol : ♣
	MOV AH, 02H
	MOV DL, 05H
	INT 21H

	; ♣ club border position : top-left corner ┌
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 7
	MOV DL, 48
	INT 10H

	; ♣ club display border : top-left corner ┌
	MOV AH, 02H
	MOV DL, 0DAH
	INT 21H

	; ♣ club display border : topline ─
	MOV DL, 0C4H
	MOV CX, 11
	club_topline:
		INT 21H
		LOOP club_topline

	; ♣ club display border : top-right corner ┐
	MOV AH, 02H
	MOV DL, 0BFH
	INT 21H

	; ♣ club display border : leftline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 8 ;ROW
	club_leftline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 48 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP club_leftline


	; ♣ club display border : rightline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 8 ;ROW
	club_rightline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 60 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP club_rightline

	; ♣ club border position : bottom-left corner └
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 15
	MOV DL, 48
	INT 10H

	; ♣ club display border : bottom-left corner └
	MOV AH, 02H
	MOV DL, 0C0H
	INT 21H

	; ♣ club display border : bottomline ─
	MOV DL, 0C4H
	MOV CX, 11
	club_bottomline:
		INT 21H
		LOOP club_bottomline

	; ♣ club display border : bottom-right corner ┘
	MOV AH, 02H
	MOV DL, 0D9H
	INT 21H


	;;;;;; ♠ Spade Card ♠ ;;;;;;

	; white shade black text
	MOV AX, 0600H
	MOV BH, 0F0H
	MOV CX, 0D21H
	MOV DX, 152DH
	INT 10H

	; ♠ spade A position : top-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 14
	MOV DL, 35
	INT 10H

	; ♠ spade display A : top-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♠ spade A position : bottom-A
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 20
	MOV DL, 43
	INT 10H

	; ♠ spade display A : bottom-A
	MOV AH, 02H
	MOV DL, 41H
	INT 21H

	; ♠ spade symbol position : ♠
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 17
	MOV DL, 39
	INT 10H

	; ♠ spade display symbol : ♠
	MOV AH, 02H
	MOV DL, 06H
	INT 21H

	; ♠ spade border position : top-left corner ┌
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 13
	MOV DL, 33
	INT 10H

	; ♠ spade display border : top-left corner ┌
	MOV AH, 02H
	MOV DL, 0DAH
	INT 21H

	; ♠ spade display border : topline ─
	MOV DL, 0C4H
	MOV CX, 11
	spade_topline:
		INT 21H
		LOOP spade_topline

	; ♠ spade display border : top-right corner ┐
	MOV AH, 02H
	MOV DL, 0BFH
	INT 21H

	; ♠ spade display border : leftline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 14 ;ROW
	spade_leftline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 33 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP spade_leftline


	; ♠ spade display border : rightline │
	MOV AH, 02H
	MOV CX, 7
	MOV BL, 14 ;ROW
	spade_rightline:
		MOV AH, 02H
		MOV BH, 00H
		MOV DH, BL ;ROW
		MOV DL, 45 ;COL
		INT 10H

		MOV DL, 0B3H
		INT 21H
		INC BL
		LOOP spade_rightline

	; ♠ spade border position : bottom-left corner └
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 21
	MOV DL, 33
	INT 10H

	; ♠ spade display border : bottom-left corner └
	MOV AH, 02H
	MOV DL, 0C0H
	INT 21H

	; ♠ spade display border : bottomline ─
	MOV DL, 0C4H
	MOV CX, 11
	spade_bottomline:
		INT 21H
		LOOP spade_bottomline

	; ♠ spade display border : bottom-right corner ┘
	MOV AH, 02H
	MOV DL, 0D9H
	INT 21H


	;;;;;; cursor position at bottom ;;;;;;
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 23   ; last row
	MOV DL, 0
	INT 10H

	MOV AX, 4C00H
	INT 21H
END
