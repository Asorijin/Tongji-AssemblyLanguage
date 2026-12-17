;===========================================================
; SNAKE.ASM
; 16-bit DOS text-mode Snake game.
;
; Map size: 30 columns x 15 rows (change MAP_W/MAP_H to resize;
; START_X/START_Y/START_FOOD_X are computed from the map size).
;
; Controls:
;   Arrow keys or W/A/S/D : change direction
;   P                     : pause / resume
;   R (after game over)   : restart
;   ESC                   : quit
;
; Video: direct writes to B800:0000 (80x25 color text)
; Keyboard: INT 16H (BIOS)
; Delay: INT 15H AH=86H (microseconds)
;===========================================================
.MODEL SMALL
.STACK 200H

MAP_W       EQU 30
MAP_H       EQU 15
MAXLEN      EQU MAP_W*MAP_H
BOARD_COL   EQU 4
BOARD_ROW   EQU 3
INNER_COL   EQU BOARD_COL+1
INNER_ROW   EQU BOARD_ROW+1
START_X     EQU MAP_W/2 - 7
START_Y     EQU MAP_H/2
START_FOOD_X EQU START_X + 4

ATTR_BORDER EQU 0EH
ATTR_BODY   EQU 0AH
ATTR_HEAD   EQU 0BH
ATTR_FOOD   EQU 0CH
ATTR_TEXT   EQU 0FH
ATTR_MSG    EQU 0EH

.DATA
    SX      DB MAXLEN DUP(0)
    SY      DB MAXLEN DUP(0)
    LEN     DW 3
    SCORE   DW 0
    DIR     DB 1                 ; 0 up, 1 right, 2 down, 3 left
    FOODX   DB 0
    FOODY   DB 0
    SEED    DW 0
    TMPX    DB 0
    TMPY    DB 0
    OLDX    DB 0
    OLDY    DB 0
    OLDHX   DB 0
    OLDHY   DB 0
    EATEN   DB 0

    PN_X    DB 0
    PN_Y    DB 0
    PN_ATTR DB 0

    TITLE_STR DB 'ASSEMBLY SNAKE   MAP 30 x 15$'
    LBL_SCORE DB 'Score: $'
    LBL_LEN   DB '  Length: $'
    LBL_CTRL  DB '  Arrows/WASD  P=pause  ESC=quit$'
    MSG_START DB 'Press any key to start$'
    MSG_PAUSE DB 'PAUSED - press P to continue$'
    MSG_OVER  DB 'GAME OVER!  R=restart  ESC=quit$'
    MSG_WIN   DB 'YOU WIN!  R=restart  ESC=quit$'
    MSG_SCORE DB 'Score: $'
    SPACES40  DB 40 DUP(' '),'$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV AX, 0B800H
    MOV ES, AX

    MOV AH, 00H
    INT 1AH
    MOV SEED, DX

NEW_GAME:
    CALL SETUP

    ; wait for a key to start
    MOV AH, 00H
    INT 16H
    CMP AL, 1BH
    JNE START_OK
    JMP EXIT_GAME
START_OK:
    CALL CLEAR_MSG

GAME_LOOP:
    CALL DELAY
    CALL POLL_KEY
    CMP AL, 1BH
    JNE LOOP_NOT_ESC
    JMP EXIT_GAME
LOOP_NOT_ESC:
    CMP AL, 'P'
    JE DO_PAUSE
    CMP AL, 'p'
    JE DO_PAUSE
    CALL UPDATE_DIR

    CALL MOVE_SNAKE
    CMP AL, 1
    JE ON_OVER
    CMP AL, 2
    JE ON_WIN
    JMP GAME_LOOP

DO_PAUSE:
    MOV PN_X, 2
    MOV PN_Y, 21
    MOV PN_ATTR, ATTR_MSG
    LEA SI, MSG_PAUSE
    CALL PRINT_STR_AT
WAIT_PAUSE:
    MOV AH, 00H
    INT 16H
    CMP AL, 1BH
    JE EXIT_GAME
    CMP AL, 'P'
    JE UNPAUSE
    CMP AL, 'p'
    JE UNPAUSE
    JMP WAIT_PAUSE
UNPAUSE:
    CALL CLEAR_MSG
    JMP GAME_LOOP

ON_OVER:
    MOV PN_X, 2
    MOV PN_Y, 21
    MOV PN_ATTR, ATTR_TEXT
    LEA SI, MSG_OVER
    CALL PRINT_STR_AT
    JMP SHOW_SCORE_AND_WAIT

ON_WIN:
    MOV PN_X, 2
    MOV PN_Y, 21
    MOV PN_ATTR, ATTR_TEXT
    LEA SI, MSG_WIN
    CALL PRINT_STR_AT

SHOW_SCORE_AND_WAIT:
    MOV PN_X, 2
    MOV PN_Y, 22
    MOV PN_ATTR, ATTR_TEXT
    LEA SI, MSG_SCORE
    CALL PRINT_STR_AT
    MOV PN_X, 9
    MOV PN_Y, 22
    MOV PN_ATTR, ATTR_TEXT
    MOV AX, SCORE
    CALL PRINT_NUM_AT

WAIT_RESTART:
    MOV AH, 00H
    INT 16H
    CMP AL, 1BH
    JE EXIT_GAME
    CMP AL, 'R'
    JNE WR_NOT_R
    JMP NEW_GAME
WR_NOT_R:
    CMP AL, 'r'
    JNE WAIT_RESTART
    JMP NEW_GAME

EXIT_GAME:
    MOV AH, 01H
    MOV CX, 0607H
    INT 10H
    MOV AX, 4C00H
    INT 21H
MAIN ENDP

;-----------------------------------------------------------
; SETUP: clear screen, draw board, initialize snake/food.
;-----------------------------------------------------------
SETUP PROC NEAR
    MOV AX, 0003H
    INT 10H
    MOV AH, 01H
    MOV CX, 2000H               ; hide cursor
    INT 10H
    MOV AX, 0B800H
    MOV ES, AX

    CALL DRAW_BOARD

    MOV PN_X, 2
    MOV PN_Y, 0
    MOV PN_ATTR, ATTR_TEXT
    LEA SI, TITLE_STR
    CALL PRINT_STR_AT

    MOV PN_X, 2
    MOV PN_Y, 1
    LEA SI, LBL_SCORE
    CALL PRINT_STR_AT
    MOV PN_X, 13
    LEA SI, LBL_LEN
    CALL PRINT_STR_AT
    MOV PN_X, 28
    LEA SI, LBL_CTRL
    CALL PRINT_STR_AT

    MOV LEN, 3
    MOV SCORE, 0
    MOV DIR, 1

    MOV AL, START_X
    MOV AH, START_Y
    MOV SX[0], AL
    MOV SY[0], AH
    DEC AL
    MOV SX[1], AL
    MOV SY[1], AH
    DEC AL
    MOV SX[2], AL
    MOV SY[2], AH

    MOV AL, START_FOOD_X
    MOV FOODX, AL
    MOV AL, START_Y
    MOV FOODY, AL

    MOV PN_X, 9
    MOV PN_Y, 1
    MOV PN_ATTR, ATTR_TEXT
    MOV AX, SCORE
    CALL PRINT_NUM_AT
    MOV PN_X, 23
    MOV PN_Y, 1
    MOV PN_ATTR, ATTR_TEXT
    MOV AX, LEN
    CALL PRINT_NUM_AT

    CALL DRAW_SNAKE
    CALL DRAW_FOOD

    MOV PN_X, 2
    MOV PN_Y, 21
    MOV PN_ATTR, ATTR_MSG
    LEA SI, MSG_START
    CALL PRINT_STR_AT
    RET
SETUP ENDP

;-----------------------------------------------------------
; DRAW_BOARD: border around the 30x15 play field.
;-----------------------------------------------------------
DRAW_BOARD PROC NEAR
    ; top border
    MOV BH, BOARD_ROW
    MOV BL, BOARD_COL
    MOV AL, '+'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    MOV CX, MAP_W
DB_TOP:
    INC BL
    MOV AL, '-'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    LOOP DB_TOP
    INC BL
    MOV AL, '+'
    MOV AH, ATTR_BORDER
    CALL PUT_AT

    ; bottom border
    MOV BH, BOARD_ROW+MAP_H+1
    MOV BL, BOARD_COL
    MOV AL, '+'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    MOV CX, MAP_W
DB_BOT:
    INC BL
    MOV AL, '-'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    LOOP DB_BOT
    INC BL
    MOV AL, '+'
    MOV AH, ATTR_BORDER
    CALL PUT_AT

    ; left and right sides
    MOV SI, BOARD_ROW+1
    MOV CX, MAP_H
DB_SIDE:
    MOV BX, SI
    MOV BH, BL
    MOV BL, BOARD_COL
    MOV AL, '|'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    MOV BL, BOARD_COL+MAP_W+1
    MOV AL, '|'
    MOV AH, ATTR_BORDER
    CALL PUT_AT
    INC SI
    LOOP DB_SIDE
    RET
DRAW_BOARD ENDP

;-----------------------------------------------------------
; DRAW_SNAKE: draw all body segments; head is index 0.
;-----------------------------------------------------------
DRAW_SNAKE PROC NEAR
    MOV CX, LEN
    XOR SI, SI
DS_LOOP:
    MOV AL, SX[SI]
    MOV AH, SY[SI]
    MOV DL, 'o'
    MOV DH, ATTR_BODY
    TEST SI, SI
    JNZ DS_DRAW
    MOV DL, '@'
    MOV DH, ATTR_HEAD
DS_DRAW:
    CALL DRAW_CELL
    INC SI
    LOOP DS_LOOP
    RET
DRAW_SNAKE ENDP

;-----------------------------------------------------------
; DRAW_FOOD: draw one '*' at FOODX/FOODY.
;-----------------------------------------------------------
DRAW_FOOD PROC NEAR
    MOV AL, FOODX
    MOV AH, FOODY
    MOV DL, '*'
    MOV DH, ATTR_FOOD
    CALL DRAW_CELL
    RET
DRAW_FOOD ENDP

;-----------------------------------------------------------
; DRAW_CELL: AL=x(0..MAP_W-1), AH=y(0..MAP_H-1),
;            DL=character, DH=attribute.
;-----------------------------------------------------------
DRAW_CELL PROC NEAR
    MOV BL, AL
    ADD BL, INNER_COL
    MOV BH, AH
    ADD BH, INNER_ROW
    MOV AL, DL
    MOV AH, DH
    CALL PUT_AT
    RET
DRAW_CELL ENDP

;-----------------------------------------------------------
; PUT_AT: write one character at screen (BL,BH).
; Input: AL=char, AH=attr.  Uses ES=B800h.
; Preserves AX, BX, CX; clobbers DI.
;-----------------------------------------------------------
PUT_AT PROC NEAR
    PUSH AX
    PUSH CX
    MOV AL, BH
    XOR AH, AH
    MOV CX, 160
    MUL CX                  ; AX = y*160
    MOV CX, BX
    MOV CH, 0
    SHL CX, 1               ; CX = x*2
    ADD AX, CX
    MOV DI, AX
    POP CX
    POP AX
    MOV ES:[DI], AL
    MOV ES:[DI+1], AH
    RET
PUT_AT ENDP

;-----------------------------------------------------------
; PRINT_STR_AT: print '$'-terminated string at PN_X/PN_Y.
;-----------------------------------------------------------
PRINT_STR_AT PROC NEAR
PS_LOOP:
    MOV AL, [SI]
    CMP AL, '$'
    JE PS_DONE
    MOV AH, PN_ATTR
    MOV BL, PN_X
    MOV BH, PN_Y
    CALL PUT_AT
    INC PN_X
    INC SI
    JMP PS_LOOP
PS_DONE:
    RET
PRINT_STR_AT ENDP

;-----------------------------------------------------------
; PRINT_NUM_AT: print AX in decimal at PN_X/PN_Y.
;-----------------------------------------------------------
PRINT_NUM_AT PROC NEAR
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    PUSH BP

    XOR CX, CX
    MOV BX, 10
PNA_DIV:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    TEST AX, AX
    JNZ PNA_DIV

    MOV SI, CX
PNA_OUT:
    POP DX
    ADD DL, '0'
    MOV AL, DL
    MOV AH, PN_ATTR
    MOV BL, PN_X
    MOV BH, PN_Y
    CALL PUT_AT
    INC PN_X
    DEC SI
    JNZ PNA_OUT

    POP BP
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM_AT ENDP

;-----------------------------------------------------------
; CLEAR_MSG: clear the message line (row 21).
;-----------------------------------------------------------
CLEAR_MSG PROC NEAR
    MOV PN_X, 2
    MOV PN_Y, 21
    MOV PN_ATTR, 0
    LEA SI, SPACES40
    CALL PRINT_STR_AT
    RET
CLEAR_MSG ENDP

;-----------------------------------------------------------
; RANDOM: 16-bit LCG, result in AX and SEED.
;-----------------------------------------------------------
RANDOM PROC NEAR
    PUSH BX
    PUSH DX
    MOV AX, SEED
    MOV BX, 25173
    MUL BX
    ADD AX, 13849
    MOV SEED, AX
    POP DX
    POP BX
    RET
RANDOM ENDP

;-----------------------------------------------------------
; CHECK_CELL: is (TMPX,TMPY) on the snake body? AL=1/0.
; Preserves BX, CX, SI.
;-----------------------------------------------------------
CHECK_CELL PROC NEAR
    PUSH BX
    PUSH CX
    PUSH SI
    MOV CX, LEN
    XOR SI, SI
CC_LOOP:
    MOV AL, TMPX
    CMP AL, SX[SI]
    JNE CC_NEXT
    MOV AL, TMPY
    CMP AL, SY[SI]
    JNE CC_NEXT
    MOV AL, 1
    JMP CC_DONE
CC_NEXT:
    INC SI
    LOOP CC_LOOP
    XOR AL, AL
CC_DONE:
    POP SI
    POP CX
    POP BX
    RET
CHECK_CELL ENDP

;-----------------------------------------------------------
; GENERATE_FOOD: choose a free cell, set FOODX/FOODY, draw.
; Returns AL=0 on success, AL=2 if the board is full (win).
;-----------------------------------------------------------
GENERATE_FOOD PROC NEAR
    MOV AX, LEN
    CMP AX, MAXLEN
    JAE GF_WIN

    MOV CX, 200
GF_TRY:
    CALL RANDOM
    XOR DX, DX
    MOV BX, MAP_W
    DIV BX
    MOV TMPX, DL
    XOR DX, DX
    MOV BX, MAP_H
    DIV BX
    MOV TMPY, DL

    CALL CHECK_CELL
    CMP AL, 0
    JE GF_PLACE
    LOOP GF_TRY

    ; fallback: scan every cell for a free one
    MOV TMPY, 0
GF_SCAN_Y:
    MOV TMPX, 0
GF_SCAN_X:
    CALL CHECK_CELL
    CMP AL, 0
    JE GF_PLACE
    INC TMPX
    CMP TMPX, MAP_W
    JB GF_SCAN_X
    INC TMPY
    CMP TMPY, MAP_H
    JB GF_SCAN_Y
    JMP GF_WIN

GF_PLACE:
    MOV AL, TMPX
    MOV FOODX, AL
    MOV AL, TMPY
    MOV FOODY, AL
    CALL DRAW_FOOD
    XOR AL, AL
    RET

GF_WIN:
    MOV AL, 2
    RET
GENERATE_FOOD ENDP

;-----------------------------------------------------------
; MOVE_SNAKE: move one step.
; Returns AL=0 continue, 1 game over, 2 win.
;-----------------------------------------------------------
MOVE_SNAKE PROC NEAR
    ; compute new head into TMPX/TMPY
    MOV AL, SX[0]
    MOV AH, SY[0]
    CMP DIR, 0
    JE MS_UP
    CMP DIR, 2
    JE MS_DOWN
    CMP DIR, 3
    JE MS_LEFT
    INC AL
    JMP MS_NEW
MS_UP:
    DEC AH
    JMP MS_NEW
MS_DOWN:
    INC AH
    JMP MS_NEW
MS_LEFT:
    DEC AL

MS_NEW:
    MOV TMPX, AL
    MOV TMPY, AH

    ; wall / border
    CMP AL, MAP_W
    JB MS_IN_X
    JMP MS_OVER
MS_IN_X:
    CMP AH, MAP_H
    JB MS_IN_Y
    JMP MS_OVER
MS_IN_Y:

    ; self collision
    CALL CHECK_CELL
    CMP AL, 1
    JNE MS_NO_HIT
    JMP MS_OVER
MS_NO_HIT:

    ; save old head and old tail
    MOV AL, SX[0]
    MOV OLDHX, AL
    MOV AL, SY[0]
    MOV OLDHY, AL
    MOV BX, LEN
    DEC BX
    MOV AL, SX[BX]
    MOV OLDX, AL
    MOV AL, SY[BX]
    MOV OLDY, AL

    ; did we eat the food?
    MOV EATEN, 0
    MOV AL, TMPX
    CMP AL, FOODX
    JNE MS_SHIFT
    MOV AL, TMPY
    CMP AL, FOODY
    JNE MS_SHIFT
    MOV EATEN, 1
    INC SCORE
    INC LEN

MS_SHIFT:
    ; shift body: body[LEN-1] .. body[1] = body[LEN-2] .. body[0]
    MOV CX, LEN
    DEC CX
    JZ MS_NO_SHIFT
    MOV SI, CX
MS_SHIFT_LOOP:
    MOV AL, SX[SI-1]
    MOV SX[SI], AL
    MOV AL, SY[SI-1]
    MOV SY[SI], AL
    DEC SI
    JNZ MS_SHIFT_LOOP

MS_NO_SHIFT:
    MOV AL, TMPX
    MOV SX[0], AL
    MOV AL, TMPY
    MOV SY[0], AL

    ; erase old tail if not growing
    CMP EATEN, 0
    JNE MS_NO_CLEAR
    MOV AL, OLDX
    MOV AH, OLDY
    MOV DL, ' '
    MOV DH, 0
    CALL DRAW_CELL

MS_NO_CLEAR:
    ; old head becomes body
    MOV AL, OLDHX
    MOV AH, OLDHY
    MOV DL, 'o'
    MOV DH, ATTR_BODY
    CALL DRAW_CELL

    ; draw new head
    MOV AL, TMPX
    MOV AH, TMPY
    MOV DL, '@'
    MOV DH, ATTR_HEAD
    CALL DRAW_CELL

    ; if eating: update score/length and place new food
    CMP EATEN, 0
    JE MS_CONT

    MOV PN_X, 9
    MOV PN_Y, 1
    MOV PN_ATTR, ATTR_TEXT
    MOV AX, SCORE
    CALL PRINT_NUM_AT
    MOV PN_X, 23
    MOV PN_Y, 1
    MOV PN_ATTR, ATTR_TEXT
    MOV AX, LEN
    CALL PRINT_NUM_AT

    MOV AX, LEN
    CMP AX, MAXLEN
    JAE MS_WIN

    CALL GENERATE_FOOD
    CMP AL, 2
    JE MS_WIN

MS_CONT:
    XOR AL, AL
    RET
MS_OVER:
    MOV AL, 1
    RET
MS_WIN:
    MOV AL, 2
    RET
MOVE_SNAKE ENDP

;-----------------------------------------------------------
; POLL_KEY: non-blocking INT 16H. Returns AL=ASCII, AH=scan;
;           AL=0 if no key.
;-----------------------------------------------------------
POLL_KEY PROC NEAR
    MOV AH, 01H
    INT 16H
    JZ PK_NONE
    MOV AH, 00H
    INT 16H
    RET
PK_NONE:
    XOR AX, AX
    RET
POLL_KEY ENDP

;-----------------------------------------------------------
; UPDATE_DIR: apply arrow keys / W,A,S,D; ignore opposites.
;-----------------------------------------------------------
UPDATE_DIR PROC NEAR
    CMP AH, 48H
    JE UD_UP
    CMP AH, 50H
    JE UD_DOWN
    CMP AH, 4BH
    JE UD_LEFT
    CMP AH, 4DH
    JE UD_RIGHT
    CMP AL, 'w'
    JE UD_UP
    CMP AL, 'W'
    JE UD_UP
    CMP AL, 's'
    JE UD_DOWN
    CMP AL, 'S'
    JE UD_DOWN
    CMP AL, 'a'
    JE UD_LEFT
    CMP AL, 'A'
    JE UD_LEFT
    CMP AL, 'd'
    JE UD_RIGHT
    CMP AL, 'D'
    JE UD_RIGHT
    RET

UD_UP:
    CMP DIR, 2
    JE UD_DONE
    MOV DIR, 0
    JMP UD_DONE
UD_DOWN:
    CMP DIR, 0
    JE UD_DONE
    MOV DIR, 2
    JMP UD_DONE
UD_LEFT:
    CMP DIR, 1
    JE UD_DONE
    MOV DIR, 3
    JMP UD_DONE
UD_RIGHT:
    CMP DIR, 3
    JE UD_DONE
    MOV DIR, 1
UD_DONE:
    RET
UPDATE_DIR ENDP

;-----------------------------------------------------------
; DELAY: ~200 ms using BIOS INT 15H AH=86H.
;-----------------------------------------------------------
DELAY PROC NEAR
    MOV CX, 3
    MOV DX, 0D40H
    MOV AH, 86H
    INT 15H
    RET
DELAY ENDP

END MAIN
