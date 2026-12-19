TITLE christmas-scene.asm
DOSSEG
.MODEL SMALL
.STACK 0100H
.DATA
	char_eyes DB 020H, 0DBH, "$"
	char_mouth DB 020H, 0DBH, "$"
	char_light_skin DB 0B1H

	color_reindeer_skin DB 006EH
	color_reindeer_skin_light DB 00E6H
	color_reindeer_eyes DB 000FH
	color_reindeer_nose DB 004CH ;00CCH
	color_reindeer_neck DB 004CH ;00CCH
	color_reindeer_horn DB 0088H
	color_reindeer_light DB 00EEH ; 009EH
	color_reindeer_ear DB 007FH
	color_reindeer_feet DB 0088H

	color_santa_skin DB 00EDH
	color_santa_eyes DB 000FH
	color_santa_suit DB 0044H
	color_santa_white DB 00FFH
	color_santa_mouth DB 004DH
	color_santa_belt DB 0088H

	str_greet1 DB "MERRY$"
	str_greet2 DB "CHRISTMAS$"
	color_greet DB 03FH

	.CODE
	MOV AX, @DATA
	MOV DS, AX
	MOV ES, AX




	; turn-off blinking attribute
    MOV AX, 1003H
    MOV BL, 0000H
    INT 10h

	;cls
	MOV AX, 0600H
	MOV BH, 003FH
	MOV CX, 0000H
	MOV DX, 184FH
	INT 10H

	;reindeer
	;skin
	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 070DH
	MOV DX, 0710H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 080AH
	MOV DX, 0814H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0907H
	MOV DX, 0915H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0A08H
	MOV DX, 0A16H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0B0EH
	MOV DX, 0B14H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0C0FH
	MOV DX, 0E15H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0F0FH
	MOV DX, 0f26H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 1010H
	MOV DX, 1023H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 110DH
	MOV DX, 1122H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 120CH
	MOV DX, 1223H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 130DH
	MOV DX, 130FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 140EH
	MOV DX, 1410H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 150FH
	MOV DX, 1511H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 1314H
	MOV DX, 1323H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 141DH
	MOV DX, 1425H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 151FH
	MOV DX, 1528H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 1625H
	MOV DX, 1629H
	INT 10H
	;tail
	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0E24H
	MOV DX, 0E27H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0D25H
	MOV DX, 0D27H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_skin
	MOV CX, 0C27H
	MOV DX, 0C28H
	INT 10H
	;nose
	MOV AX, 0600H
	MOV BH, color_reindeer_nose
	MOV CX, 0706H
	MOV DX, 0708H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_nose
	MOV CX, 0806H
	MOV DX, 0809H
	INT 10H
	;eyes
	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_reindeer_eyes
	MOV BP, OFFSET char_eyes
	MOV CX, 2
	MOV DH, 8
	MOV DL, 14
	INT 10H
	;ear
	MOV AX, 0600H
	MOV BH, color_reindeer_ear
	MOV CX, 0912H
	MOV DX, 0914H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_ear
	MOV CX, 0A13H
	MOV DX, 0A15H
	INT 10H
	;neck
	MOV AX, 0600H
	MOV BH, color_reindeer_neck
	MOV CX, 0D14H
	MOV DX, 0E15H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_neck
	MOV CX, 0E0FH
	MOV DX, 0F13H
	INT 10H

	;Horn
	;left
	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 000CH
	MOV DX, 000DH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 010EH
	MOV DX, 010EH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 020FH
	MOV DX, 050FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 030EH
	MOV DX, 030FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 050EH
	MOV DX, 050FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 060DH
	MOV DX, 060EH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 050CH
	MOV DX, 050CH
	INT 10H
	;right
	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0114H
	MOV DX, 0115H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0216H
	MOV DX, 0316H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0313H
	MOV DX, 0313H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0414H
	MOV DX, 0415H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0513H
	MOV DX, 0514H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0511H
	MOV DX, 0711H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0612H
	MOV DX, 0613H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_horn
	MOV CX, 0712H
	MOV DX, 0712H
	INT 10H

	;lights
	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 000BH
	MOV DX, 000BH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 030DH
	MOV DX, 030DH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 040BH
	MOV DX, 040BH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 0013H
	MOV DX, 0013H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 0212H
	MOV DX, 0212H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 0411H
	MOV DX, 0411H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_light
	MOV CX, 0F0DH
	MOV DX, 0F0EH
	INT 10H

	;Feet
	MOV AX, 0600H
	MOV BH, color_reindeer_feet
	MOV CX, 1512H
	MOV DX, 1513H
	INT 10H
	MOV AX, 0600H
	MOV BH, color_reindeer_feet
	MOV CX, 1611H
	MOV DX, 1614H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_reindeer_feet
	MOV CX, 162AH
	MOV DX, 162BH
	INT 10H
	MOV AX, 0600H
	MOV BH, color_reindeer_feet
	MOV CX, 1729H
	MOV DX, 172CH
	INT 10H

	;lighted skin
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 11  ;Y
	MOV DL, 13  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 2
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 12  ;Y
	MOV DL, 15  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 2
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 13  ;Y
	MOV DL, 15  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 2
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 16  ;Y
	MOV DL, 16  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 3
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 19  ;Y
	MOV DL, 20  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 4
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 12  ;Y
	MOV DL, 40  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 1
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 13  ;Y
	MOV DL, 39  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 1
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 14  ;Y
	MOV DL, 39  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 1
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 15  ;Y
	MOV DL, 37  ;X
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_reindeer_skin_light
	MOV CX, 2
	INT 10H


	;Santa
	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 011BH
	MOV DX, 0122H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 021FH
	MOV DX, 0224H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0321H
	MOV DX, 0325H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0422H
	MOV DX, 0426H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0522H
	MOV DX, 0526H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0622H
	MOV DX, 0623H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0625H
	MOV DX, 0627H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0722H
	MOV DX, 0722H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0A1BH
	MOV DX, 0A1FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0B17H
	MOV DX, 0C1FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0D20H
	MOV DX, 0D20H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 0E18H
	MOV DX, 0E1EH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 1017H
	MOV DX, 101BH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_suit
	MOV CX, 1118H
	MOV DX, 111CH
	INT 10H

	;Santa Hair & cotton
	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0628H
	MOV DX, 072AH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0219H
	MOV DX, 021EH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0318H
	MOV DX, 0320H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0417H
	MOV DX, 0421H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0515H
	MOV DX, 0521H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0614H
	MOV DX, 0621H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0713H
	MOV DX, 0721H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0815H
	MOV DX, 0821H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0916H
	MOV DX, 0920H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0A17H
	MOV DX, 0A1AH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0B15H
	MOV DX, 0C16H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0E16H
	MOV DX, 0E17H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0E1FH
	MOV DX, 0E21H
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 0F17H
	MOV DX, 0F1FH
	INT 10H

	MOV AX, 0600H
	MOV BH, color_santa_white
	MOV CX, 1218H
	MOV DX, 121CH
	INT 10H

	;Belt
	MOV AX, 0600H
	MOV BH, color_santa_belt
	MOV CX, 0D16H
	MOV DX, 0D1FH
	INT 10H

	;face & skin
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 3
	MOV DL, 25
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 4
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 4
	MOV DL, 23
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 8
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 5
	MOV DL, 23
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 9
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 6
	MOV DL, 25
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 7
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 7
	MOV DL, 27
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 4
	INT 10H

	;hand
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 11
	MOV DL, 17
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 4
	INT 10H

	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 12
	MOV DL, 18
	INT 10H
	MOV AH, 09H
	MOV AL, char_light_skin
	MOV BH, 00H
	MOV BL, color_santa_skin
	MOV CX, 3
	INT 10H

	;eyes
	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_santa_eyes
	MOV BP, OFFSET char_eyes
	MOV CX, 2
	MOV DH, 4  ; Y
	MOV DL, 26 ; X
	INT 10H

	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_santa_eyes
	MOV BP, OFFSET char_eyes
	MOV CX, 2
	MOV DH, 5  ; Y
	MOV DL, 28 ; X
	INT 10H

	;mouth
	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_santa_mouth
	MOV BP, OFFSET char_mouth
	MOV CX, 2
	MOV DH, 7  ; Y
	MOV DL, 23 ; X
	INT 10H

	;Merry Christmas
	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_greet
	MOV BP, OFFSET str_greet1
	MOV CX, 5
	MOV DH, 6  ; Y
	MOV DL, 48 ; X
	INT 10H

	MOV AH, 13H
	MOV AL, 00H
	MOV BH, 00H
	MOV BL, color_greet
	MOV BP, OFFSET str_greet2
	MOV CX, 9
	MOV DH, 7  ; Y
	MOV DL, 50 ; X
	INT 10H


	;cursor position
	MOV AH, 02H
	MOV BH, 00H
	MOV DH, 17H   ; last row
	MOV DL, 00H
	INT 10H


	MOV AX, 4C00H
	INT 21H
END
