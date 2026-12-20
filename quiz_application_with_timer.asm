.MODEL SMALL
.STACK 100H

.DATA

    NAME_BUF    DB 21
    NAME_LEN    DB 0
    NAME_TEXT   DB 21 DUP('$')
    NAME_LETTERS DB 0

    TITLE1 DB 13,10,'::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::$'
    TITLE2 DB 13,10,'        MULTI SUBJECT QUIZ APPLICATION WITH TIMER$'
    TITLE3 DB 13,10,'::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::$'
    NAME_PROMPT DB 13,10,13,10,'Enter your name to start the quiz: $'
    NAME_INVALID DB 13,10,'Invalid name! Minimum 3 letters, letters and spaces only (max 20).$'
    WELCOME_MSG DB 13,10,13,10,'Welcome, $'

    MENU_TITLE DB 13,10,13,10,':::::::::::: QUIZ MENU ::::::::::::$'
    MENU1 DB 13,10,'1. Computer Quiz$'
    MENU2 DB 13,10,'2. Cyber Quiz$'
    MENU3 DB 13,10,'3. COAL Quiz$'
    MENU0 DB 13,10,'0. Exit$'
    MENU_PROMPT DB 13,10,13,10,'Enter your choice (0-3): $'
    MENU_INVALID DB 13,10,'Invalid choice! Please enter 0, 1, 2 or 3.$'
    ALREADY_MSG DB 13,10,'You have already attempted this quiz. Please choose another subject.$'
    STATUS_DONE DB ' [Attempted]$'
    STATUS_NOT DB ' [Not Attempted]$'
    YOU_SELECTED DB 'You Selected: $'

    INSTR_TITLE DB 13,10,13,10,':::::::::::: QUIZ INSTRUCTIONS ::::::::::::$'
    INSTR1 DB 13,10,'Quiz: $'
    INSTR2 DB 13,10,'Total Questions: 10$'
    INSTR3 DB 13,10,'Total Time: 1 Minute 30 Seconds$'
    INSTR4 DB 13,10,'Answer only with A, B, C or D.$'
    INSTR5 DB 13,10,'If time finishes, remaining questions will be skipped automatically.$'
    PRESS_START DB 13,10,13,10,'Press any key to start quiz and timer...$'

    QUESTION_MSG DB ' - Question $'
    OF_10_MSG DB ' of 10$'
    TIME_LEFT_MSG DB 13,10,'Time Left: $'
    SECONDS_MSG DB ' seconds  [$'
    BAR_END DB ']$'
    ANSWER_PROMPT DB 13,10,'Enter your answer (A-D): $'
    INVALID_ANSWER DB 13,10,'Invalid answer! Only A, B, C or D is allowed.$'

    TIME_UP_MSG DB 13,10,13,10,'TIME UP! Quiz submitted automatically.$'
    RESULT_TITLE DB 13,10,13,10,':::::::::::: QUIZ RESULT ::::::::::::$'
    NAME_LABEL DB 13,10,'Student Name: $'
    QUIZ_LABEL DB 13,10,'Quiz: $'
    CORRECT_LABEL DB 13,10,'Correct Answers: $'
    WRONG_LABEL DB 13,10,'Wrong Answers: $'
    SKIP_LABEL DB 13,10,'Skipped Due To Time: $'
    PERCENT_LABEL DB 13,10,'Percentage: $'
    PERCENT_SIGN DB ' %$'

    ASK_ANOTHER_MSG DB 13,10,13,10,'Do you want to attempt another subject quiz? (Y/N): $'
    YN_INVALID DB 13,10,'Invalid input! Please press Y for Yes or N for No.$'
    ALL_DONE_MSG DB 13,10,13,10,'You have attempted all 3 quizzes.$'
    DETAILS_PROMPT DB 13,10,13,10,'Press D for Details, any other key to Exit: $'

    DETAILS_TITLE DB 13,10,13,10,':::::::::::: FINAL DETAILS ::::::::::::$'
    STATUS_LABEL DB 13,10,'Status: $'
    ATTEMPTED_MSG DB 'Attempted$'
    NOT_ATTEMPTED_MSG DB 'Not Attempted$'
    Q_LABEL DB 13,10,'Q$'
    YOUR_ANS_LABEL DB ' - Your Answer: $'
    CORRECT_ANS_LABEL DB ' | Correct Answer: $'
    STATUS2_LABEL DB ' | Status: $'
    CORRECT_WORD DB 'Correct$'
    WRONG_WORD DB 'Wrong$'
    SKIPPED_WORD DB 'Skipped (Time Up)$'

    OVERALL_TITLE DB 13,10,13,10,':::::::::::: OVERALL PROGRESS ::::::::::::$'
    ATTEMPTED_LABEL DB 13,10,'Quizzes Attempted: $'
    OUT_OF_3 DB ' / 3$'
    TOTAL_CORRECT_LABEL DB 13,10,'Total Correct Answers: $'
    OVERALL_PERCENT_LABEL DB 13,10,'Overall Percentage: $'

    THANK_YOU DB 13,10,13,10,'Thank you, $'
    THANK_YOU2 DB '! Quiz Application Finished.$'

    QUIZ1_NAME DB 'Computer Quiz$'
    QUIZ2_NAME DB 'Cyber Quiz$'
    QUIZ3_NAME DB 'COAL Quiz$'

    CUR_QUIZ DW 0
    CUR_Q DW 0
    ANS_KEY DB 0
    ATTEMPTED_COUNT DB 0

    START_TICKS DW 0
    ELAPSED DW 0
    TOTAL_TICKS DW 1638
    TOTAL_SECONDS DW 90
    TIME_UP DB 0

    CUR_CORRECT DB 0
    CUR_WRONG DB 0
    CUR_SKIP DB 0
    CUR_PERCENT DB 0

    DONE_ARR DB 3 DUP(0)
    CORRECT_ARR DB 3 DUP(0)
    WRONG_ARR DB 3 DUP(0)
    SKIP_ARR DB 3 DUP(0)
    PERCENT_ARR DB 3 DUP(0)

    CALC_Q DW 0
    DETAIL_IDX DW 0
    DETAIL_Q DW 0
    TEMP_CHAR DB 0
    TEMP_CORRECT DB 0
    TOTAL_CORRECT DB 0
    OVERALL_PERCENT DB 0

    QC1   DB 13,10,'What does CPU stand for?',13,10
          DB 'A. Central Processing Unit',13,10
          DB 'B. Computer Personal Unit',13,10
          DB 'C. Central Program Utility',13,10
          DB 'D. Control Processing User',13,10
          DB '$'

    QC2   DB 13,10,'Which memory is volatile?',13,10
          DB 'A. ROM',13,10
          DB 'B. Hard Disk',13,10
          DB 'C. RAM',13,10
          DB 'D. SSD',13,10
          DB '$'

    QC3   DB 13,10,'What is the base of the binary number system?',13,10
          DB 'A. 8',13,10
          DB 'B. 2',13,10
          DB 'C. 10',13,10
          DB 'D. 16',13,10
          DB '$'

    QC4   DB 13,10,'Which one is an input device?',13,10
          DB 'A. Monitor',13,10
          DB 'B. Printer',13,10
          DB 'C. Speaker',13,10
          DB 'D. Keyboard',13,10
          DB '$'

    QC5   DB 13,10,'Which one is an operating system?',13,10
          DB 'A. MS Word',13,10
          DB 'B. Windows',13,10
          DB 'C. Google Chrome',13,10
          DB 'D. Paint',13,10
          DB '$'

    QC6   DB 13,10,'How many bits are there in one byte?',13,10
          DB 'A. 4',13,10
          DB 'B. 16',13,10
          DB 'C. 8',13,10
          DB 'D. 32',13,10
          DB '$'

    QC7   DB 13,10,'Which one is a storage device?',13,10
          DB 'A. Mouse',13,10
          DB 'B. SSD',13,10
          DB 'C. Scanner',13,10
          DB 'D. Microphone',13,10
          DB '$'

    QC8   DB 13,10,'What does WWW stand for?',13,10
          DB 'A. World Wide Web',13,10
          DB 'B. Web World Window',13,10
          DB 'C. Wide World Website',13,10
          DB 'D. World Web Work',13,10
          DB '$'

    QC9   DB 13,10,'Which shortcut is used to copy?',13,10
          DB 'A. Ctrl+V',13,10
          DB 'B. Ctrl+X',13,10
          DB 'C. Ctrl+C',13,10
          DB 'D. Ctrl+P',13,10
          DB '$'

    QC10  DB 13,10,'What is the smallest unit of data?',13,10
          DB 'A. Byte',13,10
          DB 'B. Bit',13,10
          DB 'C. Kilobyte',13,10
          DB 'D. Megabyte',13,10
          DB '$'

    QY1   DB 13,10,'What is phishing?',13,10
          DB 'A. Fast internet',13,10
          DB 'B. Fake message to steal information',13,10
          DB 'C. Antivirus software',13,10
          DB 'D. Strong password',13,10
          DB '$'

    QY2   DB 13,10,'A strong password should contain?',13,10
          DB 'A. Only your name',13,10
          DB 'B. Only 123456',13,10
          DB 'C. Letters, numbers and symbols',13,10
          DB 'D. Your date of birth',13,10
          DB '$'

    QY3   DB 13,10,'What does malware mean?',13,10
          DB 'A. Good software',13,10
          DB 'B. Harmful software',13,10
          DB 'C. Hardware part',13,10
          DB 'D. Web browser',13,10
          DB '$'

    QY4   DB 13,10,'A firewall is used to?',13,10
          DB 'A. Increase screen brightness',13,10
          DB 'B. Block unauthorized network access',13,10
          DB 'C. Store photos',13,10
          DB 'D. Print documents',13,10
          DB '$'

    QY5   DB 13,10,'HTTPS means the website connection is?',13,10
          DB 'A. Encrypted and secure',13,10
          DB 'B. Very slow',13,10
          DB 'C. Offline',13,10
          DB 'D. Without password',13,10
          DB '$'

    QY6   DB 13,10,'An OTP should be?',13,10
          DB 'A. Shared with everyone',13,10
          DB 'B. Posted online',13,10
          DB 'C. Never shared with anyone',13,10
          DB 'D. Sent to strangers',13,10
          DB '$'

    QY7   DB 13,10,'Two-factor authentication adds?',13,10
          DB 'A. An extra security layer',13,10
          DB 'B. Extra storage',13,10
          DB 'C. Faster CPU',13,10
          DB 'D. More RAM',13,10
          DB '$'

    QY8   DB 13,10,'Antivirus helps to?',13,10
          DB 'A. Detect and remove malware',13,10
          DB 'B. Increase internet speed',13,10
          DB 'C. Charge the battery',13,10
          DB 'D. Repair the keyboard',13,10
          DB '$'

    QY9   DB 13,10,'What is a risk of public Wi-Fi?',13,10
          DB 'A. Data can be intercepted',13,10
          DB 'B. Screen becomes bright',13,10
          DB 'C. Battery charges fast',13,10
          DB 'D. Files print automatically',13,10
          DB '$'

    QY10  DB 13,10,'Best protection against data loss is?',13,10
          DB 'A. Delete files',13,10
          DB 'B. Regular backup',13,10
          DB 'C. Weak password',13,10
          DB 'D. Turn off antivirus',13,10
          DB '$'

    QL1   DB 13,10,'SHL instruction shifts bits to the?',13,10
          DB 'A. Right',13,10
          DB 'B. Left',13,10
          DB 'C. Rotate only',13,10
          DB 'D. Clear',13,10
          DB '$'

    QL2   DB 13,10,'Decimal 25 in hexadecimal is?',13,10
          DB 'A. 19H',13,10
          DB 'B. 25H',13,10
          DB 'C. 1AH',13,10
          DB 'D. 15H',13,10
          DB '$'

    QL3   DB 13,10,'LOOP instruction uses which register as counter?',13,10
          DB 'A. AX',13,10
          DB 'B. BX',13,10
          DB 'C. CX',13,10
          DB 'D. DX',13,10
          DB '$'

    QL4   DB 13,10,'DOS services are called by which interrupt?',13,10
          DB 'A. INT 10H',13,10
          DB 'B. INT 16H',13,10
          DB 'C. INT 1AH',13,10
          DB 'D. INT 21H',13,10
          DB '$'

    QL5   DB 13,10,'PROC and ENDP are used to define a?',13,10
          DB 'A. Procedure',13,10
          DB 'B. Array',13,10
          DB 'C. Segment',13,10
          DB 'D. String',13,10
          DB '$'

    QL6   DB 13,10,'AX register consists of?',13,10
          DB 'A. AL and BL',13,10
          DB 'B. AL and AH',13,10
          DB 'C. AH and BH',13,10
          DB 'D. CL and CH',13,10
          DB '$'

    QL7   DB 13,10,'CMP instruction is usually followed by?',13,10
          DB 'A. MOV',13,10
          DB 'B. PUSH',13,10
          DB 'C. Conditional jump',13,10
          DB 'D. RET',13,10
          DB '$'

    QL8   DB 13,10,'Largest unsigned value in one byte is?',13,10
          DB 'A. 255',13,10
          DB 'B. 256',13,10
          DB 'C. 127',13,10
          DB 'D. 100',13,10
          DB '$'

    QL9   DB 13,10,'INT 1AH is used to access?',13,10
          DB 'A. Keyboard',13,10
          DB 'B. Display',13,10
          DB 'C. BIOS clock ticks',13,10
          DB 'D. DOS files',13,10
          DB '$'

    QL10  DB 13,10,'Stack uses which pointer register?',13,10
          DB 'A. IP',13,10
          DB 'B. BP',13,10
          DB 'C. SI',13,10
          DB 'D. SP',13,10
          DB '$'

    QOFF_ALL DW OFFSET QC1, OFFSET QC2, OFFSET QC3, OFFSET QC4, OFFSET QC5, OFFSET QC6, OFFSET QC7, OFFSET QC8, OFFSET QC9, OFFSET QC10
    DW OFFSET QY1, OFFSET QY2, OFFSET QY3, OFFSET QY4, OFFSET QY5, OFFSET QY6, OFFSET QY7, OFFSET QY8, OFFSET QY9, OFFSET QY10
    DW OFFSET QL1, OFFSET QL2, OFFSET QL3, OFFSET QL4, OFFSET QL5, OFFSET QL6, OFFSET QL7, OFFSET QL8, OFFSET QL9, OFFSET QL10

    CORRECT_ALL DB 'ACBDBCBACBBCBBACAAABBACDABCACD'

    USER_ANS_ALL DB 30 DUP(0)

.CODE

MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

    LEA DX,TITLE1
    CALL PRINT

    LEA DX,TITLE2
    CALL PRINT

    LEA DX,TITLE3
    CALL PRINT

READ_NAME:

    LEA DX,NAME_PROMPT
    CALL PRINT

    MOV AH,0AH
    LEA DX,NAME_BUF
    INT 21H
    CALL NEW_LINE

    CMP NAME_LEN,3
    JB NAME_ERROR
    MOV NAME_LETTERS,0
    XOR DI,DI

NAME_CHECK_LOOP:

    XOR AX,AX
    MOV AL,NAME_LEN
    CMP DI,AX
    JAE NAME_CHECK_DONE
    MOV AL,NAME_TEXT[DI]
    CMP AL,' '
    JE NAME_NEXT_CHAR
    CMP AL,'A'
    JB NAME_ERROR
    CMP AL,'Z'
    JBE NAME_LETTER_FOUND
    CMP AL,'a'
    JB NAME_ERROR
    CMP AL,'z'
    JA NAME_ERROR

NAME_LETTER_FOUND:

    INC NAME_LETTERS

NAME_NEXT_CHAR:

    INC DI
    JMP NAME_CHECK_LOOP

NAME_CHECK_DONE:

    CMP NAME_LETTERS,3
    JB NAME_ERROR
    XOR BX,BX
    MOV BL,NAME_LEN
    MOV SI,OFFSET NAME_TEXT
    MOV AL,'$'
    MOV [SI+BX],AL
    JMP MAIN_MENU

NAME_ERROR:

    LEA DX,NAME_INVALID
    CALL PRINT

    JMP READ_NAME

MAIN_MENU:

    LEA DX,WELCOME_MSG
    CALL PRINT

    CALL PRINT_NAME

    LEA DX,MENU_TITLE
    CALL PRINT

    LEA DX,MENU1
    CALL PRINT

    MOV SI,0
    CALL PRINT_STATUS
    LEA DX,MENU2
    CALL PRINT

    MOV SI,1
    CALL PRINT_STATUS
    LEA DX,MENU3
    CALL PRINT

    MOV SI,2
    CALL PRINT_STATUS
    LEA DX,MENU0
    CALL PRINT

    LEA DX,MENU_PROMPT
    CALL PRINT

    CALL FLUSH_KEY

    MOV AH,00H
    INT 16H
    CMP AL,'0'
    JB MENU_ERROR
    CMP AL,'3'
    JA MENU_ERROR
    MOV TEMP_CHAR,AL
    CALL NEW_LINE

    LEA DX,YOU_SELECTED
    CALL PRINT

    MOV AL,TEMP_CHAR
    CALL PRINT_CHAR

    CALL NEW_LINE

    CMP TEMP_CHAR,'0'
    JE MENU_EXIT
    MOV AL,TEMP_CHAR
    SUB AL,'1'
    XOR AH,AH
    MOV CUR_QUIZ,AX
    MOV SI,CUR_QUIZ
    CMP DONE_ARR[SI],1
    JE ALREADY_ATTEMPTED
    JMP START_QUIZ

MENU_ERROR:

    CALL NEW_LINE

    LEA DX,MENU_INVALID
    CALL PRINT

    JMP MAIN_MENU

ALREADY_ATTEMPTED:

    LEA DX,ALREADY_MSG
    CALL PRINT

    JMP MAIN_MENU

MENU_EXIT:

    CMP ATTEMPTED_COUNT,0
    JA ASK_DETAILS
    JMP EXIT_PROGRAM

START_QUIZ:

    LEA DX,INSTR_TITLE
    CALL PRINT

    LEA DX,INSTR1
    CALL PRINT

    MOV SI,CUR_QUIZ
    CALL PRINT_QUIZ_NAME
    LEA DX,INSTR2
    CALL PRINT

    LEA DX,INSTR3
    CALL PRINT

    LEA DX,INSTR4
    CALL PRINT

    LEA DX,INSTR5
    CALL PRINT

    LEA DX,PRESS_START
    CALL PRINT

    CALL FLUSH_KEY

    MOV AH,00H
    INT 16H

    MOV CUR_Q,0
    MOV TIME_UP,0
    MOV ANS_KEY,0
    MOV ELAPSED,0
    MOV AH,00H
    INT 1AH
    MOV START_TICKS,DX

Q_LOOP:

    CMP CUR_Q,10
    JAE SUBMIT_QUIZ
    CALL DISPLAY_QUESTION
    CALL GET_ANSWER
    CMP TIME_UP,1
    JE SUBMIT_QUIZ
    MOV SI,CUR_QUIZ
    MOV DI,CUR_Q
    CALL GET_INDEX
    MOV AL,ANS_KEY
    MOV USER_ANS_ALL[SI],AL
    INC CUR_Q
    JMP Q_LOOP

SUBMIT_QUIZ:

    CALL CALC_RESULT
    CALL SHOW_RESULT
    CMP ATTEMPTED_COUNT,3
    JAE ALL_QUIZZES_DONE

ASK_ANOTHER_LOOP:

    CALL FLUSH_KEY

    LEA DX,ASK_ANOTHER_MSG
    CALL PRINT

    MOV AH,00H
    INT 16H
    CALL TO_UPPER
    CMP AL,'Y'
    JE MAIN_MENU
    CMP AL,'N'
    JE ASK_DETAILS
    CALL NEW_LINE

    LEA DX,YN_INVALID
    CALL PRINT

    JMP ASK_ANOTHER_LOOP

ALL_QUIZZES_DONE:

    LEA DX,ALL_DONE_MSG
    CALL PRINT

ASK_DETAILS:

    CALL FLUSH_KEY

    LEA DX,DETAILS_PROMPT
    CALL PRINT

    MOV AH,00H
    INT 16H
    CALL TO_UPPER
    CMP AL,'D'
    JNE EXIT_PROGRAM
    CALL SHOW_DETAILS

EXIT_PROGRAM:

    LEA DX,THANK_YOU
    CALL PRINT

    CALL PRINT_NAME

    LEA DX,THANK_YOU2
    CALL PRINT

    CALL NEW_LINE

    MOV AX,4C00H
    INT 21H

MAIN ENDP

PRINT PROC

    MOV AH,09H
    INT 21H
    RET

PRINT ENDP

NEW_LINE PROC

    MOV DL,13
    MOV AH,02H
    INT 21H
    MOV DL,10
    MOV AH,02H
    INT 21H
    RET

NEW_LINE ENDP

PRINT_CHAR PROC

    MOV DL,AL
    MOV AH,02H
    INT 21H
    RET

PRINT_CHAR ENDP

PRINT_NAME PROC

    LEA DX,NAME_TEXT
    CALL PRINT

    RET

PRINT_NAME ENDP

TO_UPPER PROC

    CMP AL,'a'
    JB TU_RET
    CMP AL,'z'
    JA TU_RET
    SUB AL,20H

TU_RET:

    RET

TO_UPPER ENDP

FLUSH_KEY PROC

FK_LOOP:

    MOV AH,01H
    INT 16H
    JZ FK_RET
    MOV AH,00H
    INT 16H
    JMP FK_LOOP

FK_RET:

    RET

FLUSH_KEY ENDP

PRINT_QUIZ_NAME PROC

    CMP SI,0
    JE PQN_0
    CMP SI,1
    JE PQN_1
    LEA DX,QUIZ3_NAME
    JMP PQN_PRINT

PQN_0:

    LEA DX,QUIZ1_NAME
    JMP PQN_PRINT

PQN_1:

    LEA DX,QUIZ2_NAME

PQN_PRINT:

    CALL PRINT

    RET

PRINT_QUIZ_NAME ENDP

PRINT_STATUS PROC

    CMP DONE_ARR[SI],1
    JE PS_DONE
    LEA DX,STATUS_NOT
    CALL PRINT

    RET

PS_DONE:

    LEA DX,STATUS_DONE
    CALL PRINT

    RET

PRINT_STATUS ENDP

GET_INDEX PROC

    MOV AX,SI
    PUSH DI
    MOV BX,10
    MUL BX
    POP DI
    ADD AX,DI
    MOV SI,AX
    RET

GET_INDEX ENDP

DISPLAY_QUESTION PROC

    CALL NEW_LINE

    MOV SI,CUR_QUIZ
    CALL PRINT_QUIZ_NAME
    LEA DX,QUESTION_MSG
    CALL PRINT

    MOV AX,CUR_Q
    INC AX
    CALL DECIMAL_OUTPUT

    LEA DX,OF_10_MSG
    CALL PRINT

    CALL DISPLAY_TIME

    MOV SI,CUR_QUIZ
    MOV DI,CUR_Q
    CALL GET_INDEX
    SHL SI,1
    MOV DX,QOFF_ALL[SI]
    CALL PRINT

    LEA DX,ANSWER_PROMPT
    CALL PRINT

    RET

DISPLAY_QUESTION ENDP

DISPLAY_TIME PROC

    CALL CHECK_TIMER
    MOV AX,ELAPSED
    XOR DX,DX
    MOV BX,18
    DIV BX
    CMP AX,TOTAL_SECONDS
    JAE DT_ZERO
    MOV BX,TOTAL_SECONDS
    SUB BX,AX
    JMP DT_PRINT

DT_ZERO:

    XOR BX,BX

DT_PRINT:

    PUSH BX
    LEA DX,TIME_LEFT_MSG
    CALL PRINT

    POP BX
    MOV AX,BX
    PUSH BX
    CALL DECIMAL_OUTPUT

    LEA DX,SECONDS_MSG
    CALL PRINT

    POP BX
    MOV AX,BX
    XOR DX,DX
    MOV CX,5
    DIV CX
    MOV CX,AX
    JCXZ DT_BAR_DONE

DT_BAR_LOOP:

    MOV AL,'#'
    PUSH CX
    CALL PRINT_CHAR

    POP CX
    LOOP DT_BAR_LOOP

DT_BAR_DONE:

    LEA DX,BAR_END
    CALL PRINT

    RET

DISPLAY_TIME ENDP

CHECK_TIMER PROC

    MOV AH,00H
    INT 1AH
    MOV AX,DX
    SUB AX,START_TICKS
    MOV ELAPSED,AX
    CMP AX,TOTAL_TICKS
    JB CT_RET
    MOV AL,1
    MOV TIME_UP,AL

CT_RET:

    RET

CHECK_TIMER ENDP

GET_ANSWER PROC

    MOV ANS_KEY,0
    CALL FLUSH_KEY

GA_LOOP:

    CALL CHECK_TIMER
    CMP TIME_UP,1
    JE GA_RET
    MOV AH,01H
    INT 16H
    JZ GA_LOOP
    MOV AH,00H
    INT 16H
    CALL TO_UPPER
    CMP AL,'A'
    JB GA_INVALID
    CMP AL,'D'
    JA GA_INVALID
    MOV ANS_KEY,AL
    MOV TEMP_CHAR,AL
    CALL NEW_LINE

    LEA DX,YOU_SELECTED
    CALL PRINT

    MOV AL,TEMP_CHAR
    CALL PRINT_CHAR

    CALL NEW_LINE

    RET

GA_INVALID:

    LEA DX,INVALID_ANSWER
    CALL PRINT

    LEA DX,ANSWER_PROMPT
    CALL PRINT

    JMP GA_LOOP

GA_RET:

    RET

GET_ANSWER ENDP

CALC_RESULT PROC

    MOV CUR_CORRECT,0
    MOV CUR_WRONG,0
    MOV CUR_SKIP,0
    MOV CALC_Q,0

CR_LOOP:

    CMP CALC_Q,10
    JAE CR_PERCENT
    MOV SI,CUR_QUIZ
    MOV DI,CALC_Q
    CALL GET_INDEX
    MOV AL,USER_ANS_ALL[SI]
    CMP AL,0
    JE CR_SKIP
    CMP AL,CORRECT_ALL[SI]
    JE CR_CORRECT
    INC CUR_WRONG
    JMP CR_NEXT

CR_CORRECT:

    INC CUR_CORRECT
    JMP CR_NEXT

CR_SKIP:

    INC CUR_SKIP

CR_NEXT:

    INC CALC_Q
    JMP CR_LOOP

CR_PERCENT:

    XOR AX,AX
    MOV AL,CUR_CORRECT
    MOV BX,100
    MUL BX
    MOV BX,10
    DIV BX
    MOV CUR_PERCENT,AL
    MOV SI,CUR_QUIZ
    MOV AL,CUR_CORRECT
    MOV CORRECT_ARR[SI],AL
    MOV AL,CUR_WRONG
    MOV WRONG_ARR[SI],AL
    MOV AL,CUR_SKIP
    MOV SKIP_ARR[SI],AL
    MOV AL,CUR_PERCENT
    MOV PERCENT_ARR[SI],AL
    MOV AL,1
    MOV DONE_ARR[SI],AL
    INC ATTEMPTED_COUNT
    RET

CALC_RESULT ENDP

SHOW_RESULT PROC

    CMP TIME_UP,1
    JNE SR_TITLE
    LEA DX,TIME_UP_MSG
    CALL PRINT

SR_TITLE:

    LEA DX,RESULT_TITLE
    CALL PRINT

    LEA DX,NAME_LABEL
    CALL PRINT

    CALL PRINT_NAME

    LEA DX,QUIZ_LABEL
    CALL PRINT

    MOV SI,CUR_QUIZ
    CALL PRINT_QUIZ_NAME
    LEA DX,CORRECT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,CUR_CORRECT
    CALL DECIMAL_OUTPUT

    LEA DX,WRONG_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,CUR_WRONG
    CALL DECIMAL_OUTPUT

    LEA DX,SKIP_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,CUR_SKIP
    CALL DECIMAL_OUTPUT

    LEA DX,PERCENT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,CUR_PERCENT
    CALL DECIMAL_OUTPUT

    LEA DX,PERCENT_SIGN
    CALL PRINT

    RET

SHOW_RESULT ENDP

SHOW_DETAILS PROC

    LEA DX,DETAILS_TITLE
    CALL PRINT

    LEA DX,NAME_LABEL
    CALL PRINT

    CALL PRINT_NAME

    MOV DETAIL_IDX,0

SD_QUIZ_LOOP:

    CMP DETAIL_IDX,3
    JAE SD_OVERALL
    LEA DX,QUIZ_LABEL
    CALL PRINT

    MOV SI,DETAIL_IDX
    CALL PRINT_QUIZ_NAME
    LEA DX,STATUS_LABEL
    CALL PRINT

    MOV SI,DETAIL_IDX
    CMP DONE_ARR[SI],1
    JE SD_ATTEMPTED
    LEA DX,NOT_ATTEMPTED_MSG
    CALL PRINT

    JMP SD_NEXT_QUIZ

SD_ATTEMPTED:

    LEA DX,ATTEMPTED_MSG
    CALL PRINT

    LEA DX,CORRECT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV SI,DETAIL_IDX
    MOV AL,CORRECT_ARR[SI]
    CALL DECIMAL_OUTPUT

    LEA DX,WRONG_LABEL
    CALL PRINT

    XOR AX,AX
    MOV SI,DETAIL_IDX
    MOV AL,WRONG_ARR[SI]
    CALL DECIMAL_OUTPUT

    LEA DX,SKIP_LABEL
    CALL PRINT

    XOR AX,AX
    MOV SI,DETAIL_IDX
    MOV AL,SKIP_ARR[SI]
    CALL DECIMAL_OUTPUT

    LEA DX,PERCENT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV SI,DETAIL_IDX
    MOV AL,PERCENT_ARR[SI]
    CALL DECIMAL_OUTPUT

    LEA DX,PERCENT_SIGN
    CALL PRINT

    MOV DETAIL_Q,0

SD_Q_LOOP:

    CMP DETAIL_Q,10
    JAE SD_NEXT_QUIZ
    LEA DX,Q_LABEL
    CALL PRINT

    MOV AX,DETAIL_Q
    INC AX
    CALL DECIMAL_OUTPUT

    MOV SI,DETAIL_IDX
    MOV DI,DETAIL_Q
    CALL GET_INDEX
    MOV AL,USER_ANS_ALL[SI]
    MOV TEMP_CHAR,AL
    MOV AL,CORRECT_ALL[SI]
    MOV TEMP_CORRECT,AL
    LEA DX,YOUR_ANS_LABEL
    CALL PRINT

    CMP TEMP_CHAR,0
    JE SD_YOUR_SKIP
    MOV AL,TEMP_CHAR
    CALL PRINT_CHAR

    JMP SD_CORRECT_PRINT

SD_YOUR_SKIP:

    MOV AL,'-'
    CALL PRINT_CHAR

SD_CORRECT_PRINT:

    LEA DX,CORRECT_ANS_LABEL
    CALL PRINT

    MOV AL,TEMP_CORRECT
    CALL PRINT_CHAR

    LEA DX,STATUS2_LABEL
    CALL PRINT

    CMP TEMP_CHAR,0
    JE SD_STATUS_SKIP
    MOV AL,TEMP_CHAR
    CMP AL,TEMP_CORRECT
    JE SD_STATUS_CORRECT
    LEA DX,WRONG_WORD
    CALL PRINT

    JMP SD_Q_NEXT

SD_STATUS_CORRECT:

    LEA DX,CORRECT_WORD
    CALL PRINT

    JMP SD_Q_NEXT

SD_STATUS_SKIP:

    LEA DX,SKIPPED_WORD
    CALL PRINT

SD_Q_NEXT:

    INC DETAIL_Q
    JMP SD_Q_LOOP

SD_NEXT_QUIZ:

    INC DETAIL_IDX
    JMP SD_QUIZ_LOOP

SD_OVERALL:

    LEA DX,OVERALL_TITLE
    CALL PRINT

    LEA DX,ATTEMPTED_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,ATTEMPTED_COUNT
    CALL DECIMAL_OUTPUT

    LEA DX,OUT_OF_3
    CALL PRINT

    XOR AX,AX
    MOV SI,0
    MOV AL,CORRECT_ARR[SI]
    MOV TOTAL_CORRECT,AL
    MOV SI,1
    MOV AL,CORRECT_ARR[SI]
    ADD TOTAL_CORRECT,AL
    MOV SI,2
    MOV AL,CORRECT_ARR[SI]
    ADD TOTAL_CORRECT,AL

    LEA DX,TOTAL_CORRECT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,TOTAL_CORRECT
    CALL DECIMAL_OUTPUT

    CMP ATTEMPTED_COUNT,0
    JE SD_PERCENT_ZERO
    XOR AX,AX
    MOV AL,ATTEMPTED_COUNT
    MOV BL,10
    MUL BL
    MOV BX,AX
    XOR AX,AX
    MOV AL,TOTAL_CORRECT
    MOV CX,100
    MUL CX
    DIV BX
    MOV OVERALL_PERCENT,AL
    JMP SD_PERCENT_PRINT

SD_PERCENT_ZERO:

    MOV OVERALL_PERCENT,0

SD_PERCENT_PRINT:

    LEA DX,OVERALL_PERCENT_LABEL
    CALL PRINT

    XOR AX,AX
    MOV AL,OVERALL_PERCENT
    CALL DECIMAL_OUTPUT

    LEA DX,PERCENT_SIGN
    CALL PRINT

    RET

SHOW_DETAILS ENDP

DECIMAL_OUTPUT PROC

    CMP AX,0
    JNE DO_START
    MOV AL,'0'
    CALL PRINT_CHAR

    RET

DO_START:

    XOR CX,CX
    MOV BX,10

DO_DIV_LOOP:

    XOR DX,DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX,0
    JNE DO_DIV_LOOP

DO_PRINT_LOOP:

    POP DX
    ADD DL,30H
    MOV AH,02H
    INT 21H
    LOOP DO_PRINT_LOOP
    RET

DECIMAL_OUTPUT ENDP

END MAIN
