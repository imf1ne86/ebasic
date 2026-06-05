REM Язык программирования "Easy BASIC"

' Формат компиляции: ".exe"-файл.
' Размер исполнительного файла (после компиляции и утилиты "PKLITE.exe"): 35138
' байт.

' Автор: Ефремов А. В.
' Язык программирования: Turbo Basic 1.0.

' Операторы языка программирования "Easy BASIC":
' PRINT, CLS, KEY, TIME, GOTO, LIST, CLEAR, RUN, YES-NO, SHOW, NOP, SOUND
' IF TRUE, IF FALSE, END, WRITE, BEEP, LOCATE, GOSUB, RETURN, LINE, REM, DATE
' LABEL, LOAD, SAVE, LOOP, LOOPEND, LET, MUL, DIV, ADD, SUB, COMPARE, PLAY
' COMPARE NOT, INPUT, DIR, EXIT, DEL, SQR, SIN, COS, TAN, ABS, INT, EXP, MEM
' INC, DEC, EVEN, ODD, MOD, SET TRUE, SET FALSE, NEG, NOT, PUSH, POP, DIVIDING
' XCHG, ROW, COLUMN, COLOR, OVERFLOW ON, OVERFLOW OFF, OVERFLOW, PRINT ASCII
' SEGMENT DATA, SEGMENT CODE, POKE, PEEK, KEYPRESSED, SET, UNSET, TEST, INW
' REGISTER READ, REGISTER WRITE, INTERRUPTION, OUT, IN, RND, RESTORE, OUTW
' DATA, READ, OFFSET CODE, INPUTS, CONCAT, CMPS, CMPS NOT, PRINTS, WRITES
' ASC, MID, LEN, CHR, ENVIRON, ABSOLUTE, MKI, CVI, STR, VAL, HEX, OCT, BIN

' машинный код подпрограммы для чтения слова из порта ввода-вывода
' (размер: 31 байт)
SUB InW INLINE
$INLINE 85, 139, 236, 139, 110, 6, 6, 82, 80, 184, 64, 0, 142, 192, 38, 139
$INLINE 22, 114, 0, 237, 62, 137, 70, 0, 88, 90, 7, 93, 202, 2, 0
END SUB
'; В двухбайтной ячейки [40h:72h] - номер порта; в двухбайтном параметре -
'; смещение переменной для записи значения порта.
'; Вызов: CALL InW(y%)
'.MODEL TINY
'.CODE
'       ORG 100h
'InW:
'       push    BP
'       mov     BP, SP
'       mov     BP, [SS:[BP+6]]
'       push    ES
'       push    DX
'       push    AX
'       mov     AX, 40h
'       mov     ES, AX
'       mov     DX, [ES:72h]
'       in      AX, DX
'       mov     [DS:[BP]], AX
'       pop     AX
'       pop     DX
'       pop     ES
'       pop     BP
'       retf    2
'
'END InW

' машинный код подпрограммы для посылки слова в порт ввода-вывода
' (размер: 31 байт)
SUB OutW INLINE
$INLINE 85, 139, 236, 139, 110, 6, 6, 82, 80, 184, 64, 0, 142, 192, 38, 139
$INLINE 22, 114, 0, 62, 139, 70, 0, 239, 88, 90, 7, 93, 202, 2, 0
END SUB
'; В двухбайтной ячейки [40h:72h] - номер порта; в двухбайтном параметре -
'; значение слова для записи в порт.
'; Вызов: CALL OutW(y%)
'.MODEL TINY
'.CODE
'       ORG 100h
'OutW:
'       push    BP
'       mov     BP, SP
'       mov     BP, [SS:[BP+6]]
'       push    ES
'       push    DX
'       push    AX
'       mov     AX, 40h
'       mov     ES, AX
'       mov     DX, [ES:72h]
'       mov     AX, [DS:[BP]]
'       out     DX, AX
'       pop     AX
'       pop     DX
'       pop     ES
'       pop     BP
'       retf    2
'
'END OutW

ON ERROR GOTO 8: DIM st$(5000), var#(26), stvar#(1 : 26), s$(1 : 4)
RANDOMIZE TIMER: REG 1, 3: CALL INTERRUPT &H10
CLS : COLOR 4: DEF SEG = 0: POKE 1047, 128
PRINT TAB(25); "Язык программирования " + CHR$(34) + "Easy BASIC" + CHR$(34)
COLOR 7: PRINT TAB(17); "(автор: Ефремов А. В., Россия, Новосибирск, 2002)": PRINT
PRINT "Свободно памяти ОЗУ:" + STR$(FRE(-1)) + " байт."
KEY 5, "Run" + CHR$(13): KEY 10, "Exit" + CHR$(13)
KEY 1, "List" + CHR$(13): KEY 2, "Clear" + CHR$(13)
KEY 3, "Load": KEY 4, "Save": KEY 6, "Dir": KEY 7, "Mem" + CHR$(13)
KEY 8, "Time" + CHR$(13): KEY 9, "Date" + CHR$(13)
LET z$ = COMMAND$: IF NOT z$ = "" THEN GOSUB 10: GOTO 6

3 PRINT : GOSUB 9: FOR x% = 1 TO 5000
4 COLOR 7, 0: PRINT : IF CSRLIN > 22 THEN GOSUB 23: CLS
GOSUB 26: PRINT "Строка номер" + STR$(x%) + ":": KEY ON
LINE INPUT "-> "; z$: GOSUB 21: IF z$ = "" THEN 7
IF (UCASE$(z$) = "DIR") OR (UCASE$(z$) = "DIR.") THEN FILES: GOTO 25
IF UCASE$(LEFT$(z$, 4)) = "DIR " THEN FILES RIGHT$(z$, LEN(z$) - 4): GOTO 25
IF UCASE$(z$) = "DIR\" THEN FILES "\": GOTO 25
IF UCASE$(z$) = "DIR.." THEN FILES "..": GOTO 25
IF UCASE$(z$) = "MEM" THEN PRINT "Свободно памяти" + STR$(FRE(-1)) + " байт.": GOTO 4
IF UCASE$(LEFT$(z$, 6)) = "LABEL " THEN PRINT "Данный оператор используется только в файлах.": GOTO 4
IF UCASE$(LEFT$(z$, 5)) = "LINE " THEN LET x% = VAL(RIGHT$(z$, LEN(z$) - 5)): GOTO 4
IF UCASE$(z$) = "TIME" THEN PRINT "Текущее время> " + TIME$ + ".": GOTO 4
IF UCASE$(z$) = "DATE" THEN PRINT "Текущая дата> " + DATE$ + ".": GOTO 4
IF UCASE$(LEFT$(z$, 5)) = "LOAD " THEN
LET z$ = RIGHT$(z$, LEN(z$) - 5): GOSUB 10
PRINT "Файл (если он существует) загружен в память.": GOTO 4
END IF
IF UCASE$(LEFT$(z$, 4)) = "DEL " THEN
FOR y% = VAL(MID$(z$, 5, INSTR(z$, ",") - 5)) TO VAL(RIGHT$(z$, LEN(z$) - INSTR(z$, ",")))
LET st$(y%) = "": NEXT y%: PRINT "Указанный набор программных строк очищен."
GOTO 4
END IF
IF UCASE$(LEFT$(z$, 5)) = "SAVE " THEN
13 LET z$ = RIGHT$(z$, LEN(z$) - 5)
OPEN z$ FOR OUTPUT AS #1 LEN = 1
FOR x% = 1 TO 5000: IF st$(x%) = "" THEN 14
LET z% = x%: FOR y% = x% + 1 TO 5000: IF st$(y%) = "" THEN 15
NEXT y%
15 PRINT #1, "LABEL" + STR$(z%) + "," + STR$(y% - 1)
FOR buf% = z% TO y% - 1: PRINT #1, st$(buf%)
LET st$(buf%) = "": NEXT buf%
14 NEXT x%: CLOSE #1
PRINT "Программа перенесена из памяти ОЗУ в файл - память ОЗУ очищена."
LET buf% = 1: LET x% = 1: GOTO 4
END IF
IF UCASE$(z$) = "CLEAR" THEN
FOR x% = 1 TO 5000: LET st$(x%) = "": NEXT x%
CLS : PRINT "Память очищена.": GOTO 3
END IF
IF UCASE$(LEFT$(z$, 5)) = "SHOW " THEN
FOR y% = VAL(MID$(z$, 6, INSTR(z$, ",") - 6)) TO VAL(RIGHT$(z$, LEN(z$) - INSTR(z$, ",")))
PRINT RIGHT$(STR$(y%), LEN(STR$(y%)) - 1) + " ";
IF st$(y%) = "" THEN PRINT "NOP" ELSE PRINT st$(y%)
NEXT y%: GOTO 4
END IF
IF UCASE$(z$) = "EXIT" THEN CLS : END
IF UCASE$(z$) = "LIST" THEN
FOR y% = 1 TO 5000
IF st$(y%) = "" THEN
IF y% = 1 THEN PRINT "Нет операторов."
GOTO 4
END IF
IF CSRLIN > 22 THEN GOSUB 23: CLS
PRINT RIGHT$(STR$(y%), LEN(STR$(y%)) - 1) + " ";
IF UCASE$(LEFT$(st$(y%), 3)) = "REM" THEN PRINT "REM" + RIGHT$(st$(y%), LEN(st$(y%)) - 3): GOTO 5
IF UCASE$(LEFT$(st$(y%), 7)) = "WRITE <" THEN PRINT "WRITE <" + RIGHT$(st$(y%), LEN(st$(y%)) - 7): GOTO 5
IF UCASE$(LEFT$(st$(y%), 12)) = "PRINT ASCII " THEN PRINT "PRINT ASCII " + RIGHT$(st$(y%), LEN(st$(y%)) - 12): GOTO 5
IF UCASE$(LEFT$(st$(y%), 6)) = "PRINT " THEN PRINT "PRINT " + RIGHT$(st$(y%), LEN(st$(y%)) - 6): GOTO 5
PRINT UCASE$(st$(y%))
5 NEXT y%: GOTO 4
END IF
IF UCASE$(z$) = "RUN" THEN 6
LET st$(x%) = z$
7 NEXT x%

6 LET a% = 1: FOR x% = 1 TO 5000: LET z$ = st$(x%): GOSUB 21: LET st$(x%) = z$
IF NOT st$(x%) = "" THEN LET a% = x%
NEXT x%
2 KEY OFF: FOR x% = 1 TO 5000
DEF SEG = 0
IF (PEEK(1047) = 132) AND (UCASE$(INKEY$) = "") THEN
CLS
PRINT "Нажата комбинация " + CHR$(34) + "<Ctrl> + <C>" + CHR$(34) + " - программа прервана."
GOTO 3
END IF

DEF SEG = segment%

IF (UCASE$(LEFT$(st$(x%), 7)) = "WRITE " + CHR$(34)) AND (RIGHT$(st$(x%), 1) = CHR$(34)) THEN PRINT MID$(st$(x%), 8, LEN(st$(x%)) - 8): GOTO 1

IF (UCASE$(LEFT$(st$(x%), 12)) = "PRINT ASCII ") AND (LEN(st$(x%)) = 13) AND (UCASE$(RIGHT$(st$(x%), 1)) > "@") AND (UCASE$(RIGHT$(st$(x%), 1)) < "[") THEN
PRINT CHR$(var#(ASC(UCASE$(RIGHT$(st$(x%), 1))) - 64));
GOTO 1
END IF

IF (LEN(st$(x%)) = 7) AND (UCASE$(RIGHT$(st$(x%), 1)) > "@") AND (UCASE$(RIGHT$(st$(x%), 1)) < "[") AND (UCASE$(LEFT$(st$(x%), 6)) = "PRINT ") THEN
LET z$ = STR$(var#(ASC(UCASE$(RIGHT$(st$(x%), 1))) - 64)): GOSUB 21
PRINT z$; : GOTO 1
END IF

IF UCASE$(LEFT$(st$(x%), 6)) = "PRINT " THEN
IF (MID$(st$(x%), 7, 1) = CHR$(34)) AND (RIGHT$(st$(x%), 1) = CHR$(34)) THEN PRINT MID$(st$(x%), 8, LEN(st$(x%)) - 8);  ELSE PRINT CHR$(VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6)));
GOTO 1
END IF

IF (UCASE$(LEFT$(st$(x%), 7)) = "LETS ST") AND (MID$(st$(x%), 8, 2) > "0,") AND (MID$(st$(x%), 8, 2) < "5,") THEN
IF (MID$(st$(x%), 10, 1) = CHR$(34)) AND (RIGHT$(st$(x%), 1) = CHR$(34)) THEN LET z$ = MID$(st$(x%), 11, LEN(st$(x%)) - 11): GOTO 46
LET y% = VAL(RIGHT$(st$(x%), 1)): IF (y% < 1) OR (y% > 4) THEN ERROR 6
LET z$ = s$(y%)
46 LET s$(VAL(MID$(st$(x%), 8, 1))) = z$: GOTO 1
END IF

IF (UCASE$(LEFT$(st$(x%), 10)) = "ENVIRON ST") AND (MID$(st$(x%), 11, 2) > "0,") AND (MID$(st$(x%), 11, 2) < "5,") THEN
IF (MID$(st$(x%), 13, 1) = CHR$(34)) AND (RIGHT$(st$(x%), 1) = CHR$(34)) THEN LET z$ = MID$(st$(x%), 14, LEN(st$(x%)) - 14): GOTO 47
LET y% = VAL(RIGHT$(st$(x%), 1)): IF (y% < 1) OR (y% > 4) THEN ERROR 6
LET z$ = s$(y%)
47 LET s$(VAL(MID$(st$(x%), 11, 1))) = ENVIRON$(z$): GOTO 1
END IF

IF (UCASE$(LEFT$(st$(x%), 4)) = "CVI ") AND (LEN(st$(x%)) = 9) AND (UCASE$(MID$(st$(x%), 5, 1)) > "@") AND (UCASE$(MID$(st$(x%), 5, 1)) < "[") AND (UCASE$(RIGHT$(st$(x%), 4)) > ",ST0") AND (UCASE$(RIGHT$(st$(x%), 4)) < ",ST5") THEN
LET z$ = s$(VAL(RIGHT$(st$(x%), 1)))
IF NOT LEN(z$) = 2 THEN ERROR 6
LET ax& = CVL(z$ + STRING$(6, 0))
LET var#(ASC(UCASE$(MID$(st$(x%), 5, 1))) - 64) = ax&: GOTO 1
END IF

LET st$(x%) = UCASE$(st$(x%))

IF (LEN(st$(x%)) = 7) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") AND (LEFT$(st$(x%), 6) = "INPUT ") THEN
INPUT, var#(ASC(RIGHT$(st$(x%), 1)) - 64): GOTO 1
END IF

IF LEFT$(st$(x%), 8) = "RESTORE " THEN
LET dt% = 0
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET rd% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET rd% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 8))
IF (rd% < 1) OR (rd% > 5000) THEN ERROR 6
GOTO 1
END IF

IF (LEFT$(st$(x%), 5) = "READ ") AND (LEN(st$(x%)) = 6) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
IF rd% = 0 THEN
CLS
PRINT "Перед использованием оператора " + CHR$(34) + "Read" + CHR$(34) + " командой " + CHR$(34) + "Restore" + CHR$(34) + " надо указать метку"
PRINT "читаемого оператора " + CHR$(34) + "Data" + CHR$(34) + "."
GOTO 3
END IF
LET z$ = st$(rd%): GOSUB 21
IF UCASE$(LEFT$(z$, 5)) <> "DATA " THEN LET r% = 2: GOTO 41
INCR dt%
LET z$ = RIGHT$(z$, LEN(z$) - 5): FOR y% = 1 TO LEN(z$)
IF (MID$(z$, y%, 1) <> "-") AND (MID$(z$, y%, 1) <> " ") AND (MID$(z$, y%, 1) <> ",") AND (MID$(z$, y%, 1) < "0") OR (MID$(z$, y%, 1) > "9") THEN LET r% = 2: GOTO 41
NEXT y%: GOSUB 33
IF NOT r% = 0 THEN
41 CLS
IF r% = 1 THEN PRINT "Нет данных в операторе " + CHR$(34) + "Data" + CHR$(34) + "." ELSE PRINT "Ошибка в написании оператора " + CHR$(34) + "Data" + CHR$(34) + "."
LET rd% = 0: LET dt% = 0: GOTO 3
END IF
LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = VAL(z$): GOTO 1
END IF

IF LEFT$(st$(x%), 5) = "CODE " THEN
LET ax& = offset& - 1: DEF SEG = codesegment%
LET z$ = RIGHT$(st$(x%), LEN(st$(x%)) - 5): FOR y% = 1 TO LEN(z$)
IF (MID$(z$, y%, 1) <> "-") AND (MID$(z$, y%, 1) <> " ") AND (MID$(z$, y%, 1) <> ",") THEN
IF (NOT MID$(z$, y%, 1) < "0") AND (NOT MID$(z$, y%, 1) > "9") THEN 42
IF (MID$(z$, y%, 1) > "@") AND (MID$(z$, y%, 1) < "[") THEN 42
LET r% = 2: GOTO 44
END IF
42 NEXT y%
LET var#(0) = CVD(MKI$(rd%) + MKI$(dt%) + STRING$(4, 0)): LET rd% = x%
FOR dt% = 1 TO 255: LET st$(0) = z$
GOSUB 33
IF NOT r% = 0 THEN
IF r% = 1 THEN 43
44 IF r% = 2 THEN
CLS
PRINT "Ошибка в написании оператора " + CHR$(34) + "Code" + CHR$(34) + "."
GOTO 3
END IF
END IF
IF (z$ > "@") AND (z$ < "[") THEN LET y% = var#(ASC(z$) - 64) ELSE LET y% = VAL(z$)
IF (y% < 0) OR (y% > 255) THEN ERROR 6
INCR ax&: POKE ax&, y%
LET z$ = st$(0): NEXT dt%
43 LET rd% = CVI(LEFT$(MKD$(var#(0)), 2))
LET dt% = CVI(MID$(MKD$(var#(0)), 2, 2))
INCR ax&: POKE ax&, 203
CALL ABSOLUTE offset&: DEF SEG = segment%: GOTO 1
END IF

IF (LEN(st$(x%)) = 9) AND (MID$(st$(x%), 4, 4) > " ST0") AND (MID$(st$(x%), 4, 4) < " ST5") AND (RIGHT$(st$(x%), 2) > ",@") AND (RIGHT$(st$(x%), 2) < ",[") THEN
LET z$ = LEFT$(st$(x%), 3)
IF z$ = "MKI" THEN
LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
LET y% = CVI(LEFT$(MKL$(ax&), 2))
LET s$(VAL(MID$(st$(x%), 7, 1))) = MKI$(y%)
GOTO 1
END IF
IF z$ = "STR" THEN
LET z$ = STR$(var#(ASC(RIGHT$(st$(x%), 1)) - 64)): GOSUB 21
LET s$(VAL(MID$(st$(x%), 7, 1))) = z$: GOTO 1
END IF
IF z$ = "HEX" THEN LET s$(VAL(MID$(st$(x%), 7, 1))) = HEX$(var#(ASC(RIGHT$(st$(x%), 1)) - 64)): GOTO 1
IF z$ = "OCT" THEN LET s$(VAL(MID$(st$(x%), 7, 1))) = OCT$(var#(ASC(RIGHT$(st$(x%), 1)) - 64)): GOTO 1
IF z$ = "BIN" THEN LET s$(VAL(MID$(st$(x%), 7, 1))) = BIN$(var#(ASC(RIGHT$(st$(x%), 1)) - 64)): GOTO 1
END IF

IF (LEN(st$(x%)) = 9) AND (LEFT$(st$(x%), 5) > "VAL @") AND (LEFT$(st$(x%), 5) < "VAL [") AND (RIGHT$(st$(x%), 4) > ",ST0") AND (RIGHT$(st$(x%), 4) < ",ST5") THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = VAL(s$(VAL(RIGHT$(st$(x%), 1))))
GOTO 1
END IF

IF (LEFT$(st$(x%), 4) = "SET ") AND (MID$(st$(x%), 5, 2) > "@,") AND (MID$(st$(x%), 5, 2) < "[,") THEN
LET z% = var#(ASC(MID$(st$(x%), 5, 1)) - 64)
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
IF (y% < 0) OR (y% > 7) OR (z% < 0) OR (z% > 255) THEN ERROR 6
LET z% = z% OR 2 ^ y%
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = z%: GOTO 1
END IF

IF (LEFT$(st$(x%), 6) = "UNSET ") AND (MID$(st$(x%), 7, 2) > "@,") AND (MID$(st$(x%), 7, 2) < "[,") THEN
LET z% = var#(ASC(MID$(st$(x%), 7, 1)) - 64)
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 8))
IF (y% < 0) OR (y% > 7) OR (z% < 0) OR (z% > 255) THEN ERROR 6
LET z% = z% AND (255 - 2 ^ y%)
LET var#(ASC(MID$(st$(x%), 7, 1)) - 64) = z%: GOTO 1
END IF

IF (LEFT$(st$(x%), 5) = "TEST ") AND (MID$(st$(x%), 6, 2) > "@,") AND (MID$(st$(x%), 6, 2) < "[,") THEN
LET z% = var#(ASC(MID$(st$(x%), 6, 1)) - 64)
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 7))
IF (y% < 0) OR (y% > 7) OR (z% < 0) OR (z% > 255) THEN ERROR 6
IF (z% AND 2 ^ y%) = 2 ^ y% THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 1
END IF

IF (LEFT$(st$(x%), 4) = "RND ") AND (LEN(st$(x%)) = 5) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = RND
GOTO 1
END IF

IF (LEFT$(st$(x%), 14) = "REGISTER READ ") AND (LEN(st$(x%)) = 18) AND (MID$(st$(x%), 15, 2) > "@,") AND (MID$(st$(x%), 15, 2) < "[,") THEN
RESTORE 29: FOR y% = 1 TO 9: READ z$: IF z$ = RIGHT$(st$(x%), 2) THEN 30
NEXT y%: GOTO 31
30 LET y% = REG(y%)
LET var#(ASC(MID$(st$(x%), 15, 1)) - 64) = CVL(MKI$(y%) + STRING$(2, 0))
GOTO 1
END IF

IF (LEFT$(st$(x%), 15) = "REGISTER WRITE ") AND (MID$(st$(x%), 18, 1) = ",") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 18))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
RESTORE 29: FOR y% = 1 TO 9: READ z$: IF z$ = MID$(st$(x%), 16, 2) THEN 32
NEXT y%: GOTO 31
32 REG y%, CVI(LEFT$(MKL$(ax&), 2)): GOTO 1
END IF

IF LEFT$(st$(x%), 13) = "INTERRUPTION " THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 13))
IF (y% < 0) OR (y% > 255) THEN ERROR 6
CALL INTERRUPT y%: GOTO 1
END IF

IF LEFT$(st$(x%), 8) = "SEGMENT " THEN
IF (LEN(st$(x%)) = 14) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 13))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
LET y% = CVI(LEFT$(MKL$(ax&), 2))
IF MID$(st$(x%), 9, 5) = "DATA " THEN DEF SEG = y%: LET segment% = y%
IF MID$(st$(x%), 9, 5) = "CODE " THEN LET codesegment% = y%
GOTO 1
END IF

IF LEFT$(st$(x%), 9) = "ABSOLUTE " THEN
IF (LEN(st$(x%)) = 10) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 9))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
LET y% = CVI(LEFT$(MKL$(ax&), 2)): CALL ABSOLUTE y%: GOTO 1
END IF

IF LEFT$(st$(x%), 12) = "OFFSET CODE " THEN
IF (LEN(st$(x%)) = 13) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 12))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
LET offset& = ax&: GOTO 1
END IF

IF LEFT$(st$(x%), 5) = "POKE " THEN
IF (MID$(st$(x%), 6, 2) > "@,") AND (MID$(st$(x%), 6, 2) < "[,") THEN LET ax& = var#(ASC(MID$(st$(x%), 6, 1)) - 64) ELSE LET ax& = VAL(MID$(st$(x%), 6, INSTR(st$(x%), ",") - 5))
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET var#(0) = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET var#(0) = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ",")))
POKE ax&, INT(var#(0)): GOTO 1
END IF

IF (LEFT$(st$(x%), 5) = "PEEK ") AND (MID$(st$(x%), 6, 2) > "@,") AND (MID$(st$(x%), 6, 2) < "[,") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 7))
LET var#(ASC(MID$(st$(x%), 6, 1)) - 64) = PEEK(ax&): GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "OUT " THEN
IF (MID$(st$(x%), 5, 2) > "@,") AND (MID$(st$(x%), 5, 2) < "[,") THEN LET ax& = var#(ASC(MID$(st$(x%), 5, 1)) - 64) ELSE LET ax& = VAL(MID$(st$(x%), 5, INSTR(st$(x%), ",") - 4))
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ",")))
IF (ax& < 0) OR (ax& > 65535) OR (y% < 0) OR (y% > 255) THEN ERROR 6
OUT CVI(LEFT$(MKL$(ax&), 2)), y%: GOTO 1
END IF

IF LEFT$(st$(x%), 5) = "OUTW " THEN
IF (MID$(st$(x%), 6, 2) > "@,") AND (MID$(st$(x%), 6, 2) < "[,") THEN LET ax& = var#(ASC(MID$(st$(x%), 6, 1)) - 64) ELSE LET ax& = VAL(MID$(st$(x%), 6, INSTR(st$(x%), ",") - 4))
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET bx& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET bx& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ",")))
IF (ax& < 0) OR (ax& > 65535) OR (bx& < 0) OR (bx& > 65535) THEN ERROR 6
LET y% = CVI(LEFT$(MKL$(bx&), 2)): GOSUB 48
CALL OutW(y%): GOSUB 49: GOTO 1
END IF

IF (LEFT$(st$(x%), 3) = "IN ") AND (MID$(st$(x%), 4, 2) > "@,") AND (MID$(st$(x%), 4, 2) < "[,") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 5))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
LET var#(ASC(MID$(st$(x%), 4, 1)) - 64) = INP(CVI(LEFT$(MKL$(ax&), 2)))
GOTO 1
END IF

IF (LEFT$(st$(x%), 4) = "INW ") AND (MID$(st$(x%), 5, 2) > "@,") AND (MID$(st$(x%), 5, 2) < "[,") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET ax& = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET ax& = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
IF (ax& < 0) OR (ax& > 65535) THEN ERROR 6
GOSUB 48: CALL InW(y%): GOSUB 49: LET bx& = CVL(MKI$(y%) + STRING$(2, 0))
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = bx&: GOTO 1
END IF

IF (LEFT$(st$(x%), 9) = "INPUTS ST") AND (LEN(st$(x%)) = 10) AND (RIGHT$(st$(x%), 1) > "0") AND (RIGHT$(st$(x%), 1) < "5") THEN
LINE INPUT s$(VAL(RIGHT$(st$(x%), 1))): GOTO 1
END IF

IF (LEFT$(st$(x%), 9) = "CONCAT ST") AND (LEN(st$(x%)) = 14) AND (MID$(st$(x%), 10, 4) > "0,ST") AND (MID$(st$(x%), 10, 4) < "5,ST") AND (RIGHT$(st$(x%), 1) > "0") AND (RIGHT$(st$(x%), 1) < "5") THEN
LET s$(VAL(MID$(st$(x%), 10, 1))) = s$(VAL(MID$(st$(x%), 10, 1))) + s$(VAL(RIGHT$(st$(x%), 1)))
GOTO 1
END IF

IF (LEFT$(st$(x%), 7) = "CMPS ST") AND (LEN(st$(x%)) = 12) AND (MID$(st$(x%), 8, 1) > "0") AND (MID$(st$(x%), 8, 1) < "5") AND (RIGHT$(st$(x%), 3) > "ST0") AND (RIGHT$(st$(x%), 3) < "ST5") THEN
LET y% = 9: GOSUB 27: IF r% = 0 THEN 1
END IF

IF (LEFT$(st$(x%), 11) = "CMPS NOT ST") AND (LEN(st$(x%)) = 16) AND (MID$(st$(x%), 12, 1) > "0") AND (MID$(st$(x%), 12, 1) < "5") AND (RIGHT$(st$(x%), 3) > "ST0") AND (RIGHT$(st$(x%), 3) < "ST5") THEN
LET y% = 13: GOSUB 27: IF r% = 0 THEN LET flag% = NOT flag%: GOTO 1
END IF

IF (LEFT$(st$(x%), 9) = "PRINTS ST") AND (LEN(st$(x%)) = 10) AND (RIGHT$(st$(x%), 1) > "0") AND (RIGHT$(st$(x%), 1) < "5") THEN PRINT s$(VAL(RIGHT$(st$(x%), 1))); : GOTO 1

IF (LEFT$(st$(x%), 9) = "WRITES ST") AND (LEN(st$(x%)) = 10) AND (RIGHT$(st$(x%), 1) > "0") AND (RIGHT$(st$(x%), 1) < "5") THEN PRINT s$(VAL(RIGHT$(st$(x%), 1))): GOTO 1

IF (LEFT$(st$(x%), 4) = "ASC ") AND (MID$(st$(x%), 5, 4) > "@,ST") AND (MID$(st$(x%), 5, 4) < "[,ST") AND (MID$(st$(x%), 9, 2) > "0,") AND (MID$(st$(x%), 9, 2) < "5,") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 10))
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = ASC(MID$(s$(VAL(MID$(st$(x%), 9, 1))), y%, 1))
GOTO 1
END IF

IF (LEFT$(st$(x%), 6) = "MID ST") AND (MID$(st$(x%), 7, 4) > "0,ST") AND (MID$(st$(x%), 7, 4) < "5,ST") AND (MID$(st$(x%), 11, 2) > "0,") AND (MID$(st$(x%), 11, 2) < "5,") AND (NOT INSTR(13, st$(x%), ",") = 0) THEN
LET z$ = MID$(st$(x%), 13, INSTR(13, st$(x%), ",") - 13)
IF (z$ > "@") AND (z$ < "[") THEN LET y% = var#(ASC(z$) - 64) ELSE LET y% = VAL(z$)
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET z% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET z% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(13, st$(x%), ",")))
LET s$(VAL(MID$(st$(x%), 7, 1))) = MID$(s$(VAL(MID$(st$(x%), 11, 1))), y%, z%)
GOTO 1
END IF

IF (LEFT$(st$(x%), 4) = "LEN ") AND (LEN(st$(x%)) = 9) AND (MID$(st$(x%), 5, 4) > "@,ST") AND (MID$(st$(x%), 5, 4) < "[,ST") AND (RIGHT$(st$(x%), 1) > "0") AND (RIGHT$(st$(x%), 1) < "5") THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = LEN(s$(VAL(RIGHT$(st$(x%), 1))))
GOTO 1
END IF

IF (LEFT$(st$(x%), 6) = "CHR ST") AND (MID$(st$(x%), 7, 2) > "0,") AND (MID$(st$(x%), 7, 2) < "5,") THEN
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET y% = var#(ASC(RIGHT$(st$(x%), 1)) - 64) ELSE LET y% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 8))
LET s$(VAL(MID$(st$(x%), 7, 1))) = CHR$(y%): GOTO 1
END IF

IF LEFT$(st$(x%), 10) = "KEYPRESSED" THEN
LET flag% = 0: LET z$ = INKEY$: GOSUB 26
IF NOT z$ = "" THEN LET flag% = -1
IF LEN(st$(x%)) = 10 THEN 1
IF (LEN(st$(x%)) = 12) AND (RIGHT$(st$(x%), 2) > " @") AND (RIGHT$(st$(x%), 2) < " [") THEN
IF z$ <> "" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = ASC(z$)
END IF
GOTO 1
END IF

IF LEFT$(st$(x%), 9) = "DIVIDING " THEN
IF (MID$(st$(x%), 10, 2) < "A,") OR (MID$(st$(x%), 10, 2) > "Z,") THEN 16
LET y% = ABS((var#(ASC(MID$(st$(x%), 10, 1)) - 64)))
LET z% = -1
IF (LEN(st$(x%)) = 12) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET z% = ABS(var#(ASC(RIGHT$(st$(x%), 1)) - 64))
IF z% = -1 THEN LET z% = ABS(INT(VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 11))))
IF z% < 1 THEN CLS : PRINT "Деление не возможно.": GOTO 3
IF y% / z% = y% \ z% THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 1
END IF

IF (LEN(st$(x%)) = 8) AND (LEFT$(st$(x%), 5) = "XCHG ") AND (MID$(st$(x%), 6, 2) > "@,") AND (MID$(st$(x%), 6, 2) < "[,") AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
SWAP var#(ASC(MID$(st$(x%), 6, 1)) - 64), var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF

IF LEFT$(st$(x%), 6) = "COLOR " THEN
LET y% = -1: LET z% = -1
IF (MID$(st$(x%), 7, 2) > "@,") AND (MID$(st$(x%), 7, 2) < "[,") THEN LET y% = var#(ASC(MID$(st$(x%), 7, 1)) - 64)
IF y% = -1 THEN LET y% = VAL(MID$(st$(x%), 7, INSTR(st$(x%), ",") - 6))
IF (y% < 0) OR (y% > 15) THEN LET y% = 7
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN LET z% = var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF z% = -1 THEN LET z% = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ",")))
IF (z% < 0) OR (z% > 15) THEN LET z% = 0
COLOR y%, z%: GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "LET " THEN
IF (MID$(st$(x%), 5, 1) > "@") AND (MID$(st$(x%), 5, 1) < "[") AND (MID$(st$(x%), 6, 1) = ",") THEN
IF (LEN(st$(x%)) = 7) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF
GOTO 16
END IF

IF LEFT$(st$(x%), 4) = "MOD " THEN
IF (MID$(st$(x%), 5, 2) < "A,") OR (MID$(st$(x%), 5, 2) > "Z,") THEN 16
IF (LEN(st$(x%)) = 7) AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) MOD var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) MOD VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "MUL " THEN
IF (MID$(st$(x%), 5, 2) < "A,") OR (MID$(st$(x%), 5, 2) > "Z,") THEN 16
IF (LEN(st$(x%)) = 7) AND ((RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[")) THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) * var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) * VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "DIV " THEN
IF (MID$(st$(x%), 5, 2) < "A,") OR (MID$(st$(x%), 5, 2) > "Z,") THEN 16
IF (LEN(st$(x%)) = 7) AND ((RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[")) THEN
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) / var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
LET var#(ASC(MID$(st$(x%), 5, 1)) - 64) = var#(ASC(MID$(st$(x%), 5, 1)) - 64) / VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "ADD " THEN
IF (MID$(st$(x%), 5, 2) < "A,") OR (MID$(st$(x%), 5, 2) > "Z,") THEN 16
IF (LEN(st$(x%)) = 7) AND ((RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[")) THEN
INCR var#(ASC(MID$(st$(x%), 5, 1)) - 64), var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
INCR var#(ASC(MID$(st$(x%), 5, 1)) - 64), VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF

IF LEFT$(st$(x%), 4) = "SUB " THEN
IF (MID$(st$(x%), 5, 2) < "A,") OR (MID$(st$(x%), 5, 2) > "Z,") THEN 16
IF (LEN(st$(x%)) = 7) AND ((RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[")) THEN
DECR var#(ASC(MID$(st$(x%), 5, 1)) - 64), var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF
DECR var#(ASC(MID$(st$(x%), 5, 1)) - 64), VAL(RIGHT$(st$(x%), LEN(st$(x%)) - 6))
GOTO 1
END IF

IF (LEN(st$(x%)) = 8) AND (LEFT$(st$(x%), 7) = "COLUMN ") AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = POS(0)
GOTO 1
END IF

IF (LEFT$(st$(x%), 6) = "PLAY " + CHR$(34)) AND (RIGHT$(st$(x%), 1) = CHR$(34)) THEN PLAY MID$(st$(x%), 7, LEN(st$(x%)) - 7): GOTO 1

IF LEFT$(st$(x%), 6) = "SOUND " THEN
LET z$ = MID$(st$(x%), 7, INSTR(st$(x%), ",") - 7)
LET st$(0) = RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ","))
GOSUB 24: SOUND y%, z%: GOTO 1
END IF

IF LEFT$(st$(x%), 12) = "COMPARE NOT " THEN
LET r% = 13: GOSUB 17: IF r% = 0 THEN 3
LET flag% = NOT flag%: GOTO 1
END IF

IF LEFT$(st$(x%), 8) = "COMPARE " THEN
LET r% = 9: GOSUB 17: IF r% = 0 THEN 3
GOTO 1
END IF

IF LEFT$(st$(x%), 5) = "GOTO " THEN
LET y% = 5: GOSUB 22: GOTO 1
END IF

IF LEFT$(st$(x%), 5) = "LOOP " THEN
LET z$ = RIGHT$(st$(x%), LEN(st$(x%)) - 5): LET cx& = 0
IF (LEN(z$) = 1) AND (z$ > "@") AND (z$ < "[") THEN LET cx& = var#(ASC(z$) - 64)
IF cx& = 0 THEN LET cx& = VAL(z$)
IF cx& < 1 THEN LET cx& = 1
GOTO 1
END IF

IF LEFT$(st$(x%), 8) = "LOOPEND " THEN
IF cx& = 1 THEN 1
DECR cx&: LET y% = 8: GOSUB 22: GOTO 1
END IF

IF LEFT$(st$(x%), 6) = "GOSUB " THEN
IF buflag% = 0 THEN CLS : PRINT "Одна подпрограмма итак уже вызвана - вторая не может вызваться.": GOTO 3
LET buflag% = 0: LET buf% = x%
LET y% = 6: GOSUB 22: GOTO 1
END IF

IF LEFT$(st$(x%), 6) = "RETURN" THEN
IF buflag% = -1 THEN CLS : PRINT "Подпрограмма не вызывалась - возврат не может быть.": GOTO 3
LET buflag% = -1
IF MID$(st$(x%), 7, 1) = " " THEN LET y% = 7: GOSUB 22 ELSE LET x% = buf%
GOTO 1
END IF

IF (LEN(st$(x%)) = 5) AND (MID$(st$(x%), 4, 1) = " ") AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
IF LEFT$(st$(x%), 3) = "ROW" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = CSRLIN
IF LEFT$(st$(x%), 3) = "INC" THEN INCR var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF LEFT$(st$(x%), 3) = "DEC" THEN DECR var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF LEFT$(st$(x%), 3) = "NEG" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = -var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF LEFT$(st$(x%), 3) = "NOT" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = NOT var#(ASC(RIGHT$(st$(x%), 1)) - 64)
IF LEFT$(st$(x%), 3) = "ODD" THEN IF NOT var#(ASC(RIGHT$(st$(x%), 1)) - 64) / 2 = var#(ASC(RIGHT$(st$(x%), 1)) - 64) \ 2 THEN LET flag% = -1 ELSE LET flag% = 0
IF LEFT$(st$(x%), 3) = "POP" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = stvar#(ASC(RIGHT$(st$(x%), 1)) - 64): GOTO 1
IF LEFT$(st$(x%), 3) = "SQR" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = SQR(var#(ASC(RIGHT$(st$(x%), 1)) - 64))
IF LEFT$(st$(x%), 3) = "SIN" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = SIN(var#(ASC(RIGHT$(st$(x%), 1)) - 64) * .017453292#)
IF LEFT$(st$(x%), 3) = "COS" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = COS(var#(ASC(RIGHT$(st$(x%), 1)) - 64) * .017453292#)
IF LEFT$(st$(x%), 3) = "TAN" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = TAN(var#(ASC(RIGHT$(st$(x%), 1)) - 64) * .017453292#)
IF LEFT$(st$(x%), 3) = "ABS" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = ABS(var#(ASC(RIGHT$(st$(x%), 1)) - 64))
IF LEFT$(st$(x%), 3) = "INT" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = INT(var#(ASC(RIGHT$(st$(x%), 1)) - 64))
IF LEFT$(st$(x%), 3) = "EXP" THEN LET var#(ASC(RIGHT$(st$(x%), 1)) - 64) = EXP(var#(ASC(RIGHT$(st$(x%), 1)) - 64))
GOTO 1
END IF

IF (LEN(st$(x%)) = 6) AND (MID$(st$(x%), 5, 1) = " ") AND (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
IF LEFT$(st$(x%), 4) = "EVEN" THEN IF var#(ASC(RIGHT$(st$(x%), 1)) - 64) / 2 = var#(ASC(RIGHT$(st$(x%), 1)) - 64) \ 2 THEN LET flag% = -1 ELSE LET flag% = 0
IF LEFT$(st$(x%), 4) = "PUSH" THEN LET stvar#(ASC(RIGHT$(st$(x%), 1)) - 64) = var#(ASC(RIGHT$(st$(x%), 1)) - 64)
GOTO 1
END IF

IF st$(x%) = "SET TRUE" THEN LET flag% = -1: GOTO 1

IF st$(x%) = "SET FALSE" THEN LET flag% = 0: GOTO 1

IF st$(x%) = "OVERFLOW ON" THEN LET overfl% = -1: GOTO 1

IF st$(x%) = "OVERFLOW OFF" THEN LET overfl% = 0: GOTO 1

IF st$(x%) = "OVERFLOW" THEN LET flag% = er%: LET er% = 0: GOTO 1

IF st$(x%) = "CLS" THEN CLS : GOTO 1

IF st$(x%) = "KEY" THEN GOSUB 23: GOTO 1

IF LEFT$(st$(x%), 5) = "TIME " THEN
LET z$ = RIGHT$(st$(x%), LEN(st$(x%)) - 5): LET var#(0) = 0
IF (LEN(z$) = 1) AND (z$ > "@") AND (z$ < "[") THEN LET var#(0) = var#(ASC(z$) - 64)
IF var#(0) = 0 THEN LET var#(0) = VAL(z$)
FOR z% = 1 TO 18.2065 * var#(0): LET y% = PEEK(&H46C)
WHILE y% = PEEK(&H46C): WEND: NEXT z%: GOTO 1
END IF

IF st$(x%) = "YES-NO" THEN
LET z$ = "": WHILE (z$ <> "Y") AND (z$ <> "N") AND (z$ <> CHR$(13)) AND (z$ <> CHR$(27))
LET z$ = UCASE$(INKEY$): WEND
IF (z$ = "Y") OR (z$ = CHR$(13)) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 1
END IF

IF LEFT$(st$(x%), 8) = "IF TRUE " THEN
IF flag% = -1 THEN LET y% = 8: GOSUB 22
GOTO 1
END IF

IF LEFT$(st$(x%), 9) = "IF FALSE " THEN
IF flag% = 0 THEN LET y% = 9: GOSUB 22
GOTO 1
END IF

IF LEFT$(st$(x%), 7) = "LOCATE " THEN
LET z$ = MID$(st$(x%), 8, INSTR(st$(x%), ",") - 8)
LET st$(0) = RIGHT$(st$(x%), LEN(st$(x%)) - INSTR(st$(x%), ","))
GOSUB 24: LOCATE y%, z%: GOTO 1
END IF

IF st$(x%) = "BEEP" THEN BEEP: GOTO 1

RESTORE 28: FOR y% = 1 TO 13: READ z$: IF st$(x%) = z$ THEN 1
NEXT y%: FOR y% = 1 TO 8: READ z$
IF LEFT$(st$(x%), LEN(z$) + 1) = z$ + " " THEN 1
NEXT y%

IF (st$(x%) = "END") OR (x% > a%) THEN 3
IF (NOT st$(x%) = "NOP") AND (NOT st$(x%) = "") THEN CLS : PRINT "Неизвестный оператор " + CHR$(34) + st$(x%) + CHR$(34) + " - происходит прерывание.": GOTO 3
1 NEXT x%: GOTO 3

8 IF (ERL = 11) OR (ERL = 13) THEN RESUME NEXT
IF (ERL = 10) OR (ERL = 12) THEN RESUME 11
IF ERR = 6 THEN IF overfl% = -1 THEN LET er% = -1: RESUME NEXT
CLS : IF ERR = 6 THEN PRINT "Числовое переполнение." ELSE PRINT "Произошёл сбой."
RESUME 3

9 FOR y% = 1 TO 26: LET stvar#(y%) = 0: LET var#(y%) = 0
NEXT y%: LET overfl% = 0: LET er% = 0: LET offset& = 0
LET flag% = 0: LET buf% = 1: LET buflag% = -1: LET cx& = 1
FOR y% = 1 TO 4: LET s$(y%) = "": NEXT y%
FOR y% = 1 TO 9: REG y%, 0: NEXT y%
LET segment% = 0: codesegment% = 0: RETURN

16 CLS : PRINT "Имя переменной не известно интерпретатору.": GOTO 3

17 IF (MID$(st$(x%), r%, 1) < "A") OR (MID$(st$(x%), r%, 1) > "Z") THEN
LET r% = 0
PRINT "Неизвестная интепретатору переменная.": GOTO 18
END IF
LET z$ = MID$(st$(x%), r% + 1, 1): LET y% = ASC(MID$(st$(x%), r%, 1)) - 64
IF (z$ <> "<") AND (z$ <> "=") AND (z$ <> ">") THEN
LET r% = 0
PRINT "Неизвестный символ сравнения.": GOTO 18
END IF
IF (RIGHT$(st$(x%), 1) > "@") AND (RIGHT$(st$(x%), 1) < "[") THEN
LET z% = ASC(RIGHT$(st$(x%), 1)) - 64
IF z$ = "<" THEN
IF var#(y%) < var#(z%) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 18
END IF
IF z$ = "=" THEN
IF var#(y%) = var#(z%) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 18
END IF
IF var#(y%) > var#(z%) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 18
END IF
LET var#(0) = VAL(RIGHT$(st$(x%), LEN(st$(x%)) - r% - 1))
IF z$ = "<" THEN
IF var#(y%) < var#(0) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 18
END IF
IF z$ = "=" THEN
IF var#(y%) = var#(0) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 18
END IF
IF var#(y%) > var#(0) THEN LET flag% = -1 ELSE LET flag% = 0
18 RETURN

21 FOR y% = 1 TO LEN(z$): IF NOT MID$(z$, y%, 1) = " " THEN 19
NEXT y%
19 LET z$ = RIGHT$(z$, LEN(z$) - y% + 1)
FOR y% = LEN(z$) TO 1 STEP -1: IF NOT MID$(z$, y%, 1) = " " THEN 20
NEXT y%
20 LET z$ = LEFT$(z$, y%): RETURN

22 LET z$ = RIGHT$(st$(x%), LEN(st$(x%)) - y%): LET x% = 0
IF (LEN(z$) = 1) AND (z$ > "@") AND (z$ < "[") THEN LET x% = var#(ASC(z$) - 64)
IF x% = 0 THEN LET x% = VAL(z$)
IF (x% < 1) OR (x% > 5000) THEN LET x% = 1
DECR x%: RETURN

23 GOSUB 26: WHILE INKEY$ = "": WEND: RETURN

24 LET y% = 0: LET z% = 0
IF (LEN(z$) = 1) AND (z$ > "@") AND (z$ < "[") THEN LET y% = var#(ASC(z$) - 64)
IF (LEN(st$(0)) = 1) AND (st$(0) > "@") AND (st$(0) < "[") THEN LET z% = var#(ASC(st$(0)) - 64)
IF y% = 0 THEN LET y% = VAL(z$)
IF z% = 0 THEN LET z% = VAL(st$(0))
RETURN

25 GOSUB 23: GOTO 4

26 REG 1, &HC00: CALL INTERRUPT &H21: RETURN

10 LET x% = 0: OPEN z$ FOR INPUT AS #1 LEN = 1
WHILE NOT EOF(1): LINE INPUT #1, z$
IF UCASE$(LEFT$(z$, 6)) = "LABEL " THEN
FOR y% = VAL(MID$(z$, 7, INSTR(z$, ",") - 7)) TO VAL(RIGHT$(z$, LEN(z$) - INSTR(z$, ",")))
LINE INPUT #1, z$: LET st$(y%) = z$: NEXT y%: GOTO 12
END IF
INCR x%: LET st$(x%) = z$
12 WEND
11 CLOSE #1: GOSUB 9: RETURN

33 LET r% = 0: IF RIGHT$(z$, 1) = "," THEN 34
LET z% = 0: FOR y% = 1 TO LEN(z$)
IF MID$(z$, y%, 1) = "," THEN LET z% = z% + 1
NEXT y%
IF z% = 0 THEN
IF NOT dt% = 1 THEN 37
GOTO 40
END IF
IF dt% = z% + 1 THEN
FOR y% = LEN(z$) TO 1 STEP -1: IF MID$(z$, y%, 1) = "," THEN 36
NEXT y%
36 LET z$ = RIGHT$(z$, LEN(z$) - y%): GOTO 40
END IF
LET z% = 0: FOR y% = 1 TO LEN(z$)
IF MID$(z$, y%, 1) = "," THEN LET z% = z% + 1
IF z% = dt% THEN 38
NEXT y%
37 LET r% = 1: GOTO 35
34 LET r% = 2: GOTO 35
38 FOR z% = y% - 1 TO 1 STEP -1
IF MID$(z$, z%, 1) = "," THEN 39
NEXT z%
39 LET z$ = MID$(z$, z% + 1, y% - z% - 1)
40 GOSUB 21
35 RETURN

27 LET z$ = MID$(st$(x%), y%, 1): LET r% = 0
IF z$ = "=" THEN
IF s$(VAL(MID$(st$(x%), y% - 1, 1))) = s$(VAL(RIGHT$(st$(x%), 1))) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 45
END IF
IF z$ = ">" THEN
IF s$(VAL(MID$(st$(x%), y% - 1, 1))) > s$(VAL(RIGHT$(st$(x%), 1))) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 45
END IF
IF z$ = "<" THEN
IF s$(VAL(MID$(st$(x%), y% - 1, 1))) < s$(VAL(RIGHT$(st$(x%), 1))) THEN LET flag% = -1 ELSE LET flag% = 0
GOTO 45
END IF
LET r% = 1
45 RETURN

48 DEF SEG = &H40
LET bx& = CVL(CHR$(PEEK(&H72)) + CHR$(PEEK(&H73)) + SPACE$(2))
POKE &H72, ASC(MKL$(ax&)): POKE &H73, ASC(MID$(MKL$(ax&), 2, 1)): RETURN

49 POKE &H72, ASC(MKL$(bx&)): POKE &H73, ASC(MID$(MKL$(bx&), 2, 1))
DEF SEG = segment%: RETURN

31 CLS : PRINT "Неизвестный интепретатору регистр.": GOTO 3

28 DATA "REM", "CLEAR", "EXIT", "LIST", "RUN", "MEM", "NOP", "TIME", "DATE"
DATA "DIR", "DIR\", "DIR.", "DIR.."

DATA "REM", "LINE", "SHOW", "LOAD", "SAVE", "DIR", "DEL", "DATA"

29 DATA "AX", "BX", "CX", "DX", "SI", "DI", "BP", "DS", "ES"