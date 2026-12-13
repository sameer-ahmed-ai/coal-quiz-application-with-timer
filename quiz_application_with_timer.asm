.MODEL SMALL
.STACK 100H
.DATA

    W1 DB 13,10,'::::::: QUIZ APPLICATION WITH TIMER :::::::$'
    W2 DB 13,10,'Single User MCQ Quiz$'
    W3 DB 13,10,'Total Questions: 10$'
    W4 DB 13,10,'Total Time: 2 Minutes (One Overall Timer)$'
    W5 DB 13,10,'Press A, B, C or D to answer a question.$'
    W6 DB 13,10,'Press S to SKIP a question (Skip is permanent).$'
    W7 DB 13,10,'Press any key to START the quiz...$'

    Q1 DB 13,10,'Q1. What does the SHL instruction do?',13,10,'A. It shifts bits to the right',13,10,'B. It shifts bits to the left (value x 2)',13,10,'C. It adds two numbers',13,10,'D. It clears the memory',13,10,'$'
    Q2 DB 13,10,'Q2. What is the Hexadecimal of Decimal 25?',13,10,'A. 19H',13,10,'B. 25H',13,10,'C. 1AH',13,10,'D. 21H',13,10,'$'
    Q3 DB 13,10,'Q3. Which register does the LOOP instruction use as a counter?',13,10,'A. AX',13,10,'B. BX',13,10,'C. CX',13,10,'D. DX',13,10,'$'
    Q4 DB 13,10,'Q4. Which interrupt is used for DOS services (input/output)?',13,10,'A. INT 10H',13,10,'B. INT 16H',13,10,'C. INT 1AH',13,10,'D. INT 21H',13,10,'$'
    Q5 DB 13,10,'Q5. What are PROC and ENDP used for?',13,10,'A. To define a procedure',13,10,'B. To define an array',13,10,'C. To define a variable',13,10,'D. To run a loop',13,10,'$'
    Q6 DB 13,10,'Q6. The AX register of 8086 is made of which two 8-bit registers?',13,10,'A. BL and BH',13,10,'B. AL and AH',13,10,'C. CL and CH',13,10,'D. DL and DH',13,10,'$'
    Q7 DB 13,10,'Q7. Which instruction is mostly used after the CMP instruction?',13,10,'A. PUSH',13,10,'B. RET',13,10,'C. Conditional Jump (JE, JNE)',13,10,'D. MOV',13,10,'$'
    Q8 DB 13,10,'Q8. What is the largest unsigned value that can be stored in one Byte?',13,10,'A. 255',13,10,'B. 127',13,10,'C. 256',13,10,'D. 100',13,10,'$'
    Q9 DB 13,10,'Q9. What is INT 1AH used for?',13,10,'A. For keyboard input',13,10,'B. For printing on screen',13,10,'C. For BIOS Clock / System Time (ticks)',13,10,'D. For opening a file',13,10,'$'
    Q10 DB 13,10,'Q10. Which register is used with the Stack in 8086?',13,10,'A. IP',13,10,'B. CS',13,10,'C. DS',13,10,'D. SP (Stack Pointer)',13,10,'$'

    QOFF DW OFFSET Q1, OFFSET Q2, OFFSET Q3, OFFSET Q4, OFFSET Q5
         DW OFFSET Q6, OFFSET Q7, OFFSET Q8, OFFSET Q9, OFFSET Q10
    CORRECT_ANS DB 'B','A','C','D','A','B','C','A','C','D'
    USER_ANS    DB 10 DUP(0)

    TOTAL_Q       DW 10
    CUR_Q         DW 0
    ANS_KEY       DB 0
    START_TICKS   DW 0
    ELAPSED       DW 0
    TOTAL_TICKS   DW 2184
    TOTAL_SECONDS DW 120
    TIME_UP       DB 0
    CORRECT_COUNT DB 0
    WRONG_COUNT   DB 0
    SKIP_COUNT    DB 0
    PERCENT       DB 0

    R1 DB 13,10,'::::::: TIME UP QUIZ AUTO-SUBMITTED :::::::$'
    R2 DB 13,10,'::::::: QUIZ COMPLETED ::::::$'
    R3 DB 13,10,'Total Correct: $'
    R4 DB 13,10,'Total Wrong: $'
    R5 DB 13,10,'Total Skipped: $'
    R6 DB 13,10,'Percentage: $'
    R7 DB 13,10,' %$'
    MSG_D DB 13,10,'Press D to View Quiz Details, Any other key to Exit...$'
    R9 DB 13,10,'::::::: QUIZ DETAILS ::::::$'
    R10 DB 13,10,' -> Your Answer: $'
    R11 DB 13,10,' -> Status: $'
    R12 DB 'Correct$'
    R13 DB 'Wrong$'
    R14 DB 'Skipped$'
    R15 DB 13,10,'::::::: THANK YOU QUIZ FINISHED :::::::$'
    R16 DB ' -> Correct Answer: $'
    R17 DB 13,10,'Press Y to Start Quiz Again or Press N to Exit...$'
    SEL1 DB 'You Selected: $'
    INV1 DB 13,10,'Invalid Input! Press only A, B, C, D or S.$'
    T1 DB 13,10,'Time Left: $'
    T2 DB ' Sec  $'

.CODE

MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

    MOV AH,09H
    LEA DX,W1
    INT 21H

    MOV AH,09H
    LEA DX,W2
    INT 21H

    MOV AH,09H
    LEA DX,W3
    INT 21H

    MOV AH,09H
    LEA DX,W4
    INT 21H

    MOV AH,09H
    LEA DX,W5
    INT 21H

    MOV AH,09H
    LEA DX,W6
    INT 21H

    MOV AH,09H
    LEA DX,W7
    INT 21H

    MOV AH,00H
    INT 16H

START_QUIZ:

    MOV AH,00H
    INT 1AH
    MOV START_TICKS,DX

Q_LOOP:

    MOV AX,CUR_Q
    CMP AX,TOTAL_Q
    JAE SUBMIT

    CALL DISPLAY_QUESTION
    CALL DISPLAY_TIME
    CALL GET_ANSWER

    CMP TIME_UP,1
    JE SUBMIT

    MOV SI,CUR_Q
    MOV AL,ANS_KEY
    CMP AL,'S'

    JE Q_SKIP
    MOV USER_ANS[SI],AL
    JMP Q_NEXT

Q_SKIP:

    MOV USER_ANS[SI],0

Q_NEXT:

    INC CUR_Q
    JMP Q_LOOP

SUBMIT:

    CALL CALC_RESULT

    CMP TIME_UP,1
    JNE SHOW_SUMMARY

    MOV AH,09H
    LEA DX,R1
    INT 21H

    JMP SHOW_SUMMARY

SHOW_SUMMARY:

    MOV AH,09H
    LEA DX,R2
    INT 21H

    MOV AH,09H
    LEA DX,R3
    INT 21H

    MOV BL,CORRECT_COUNT
    XOR BH,BH

    CALL DECIMAL_OUTPUT
    CALL NEW_LINE

    MOV AH,09H
    LEA DX,R4
    INT 21H

    MOV BL,WRONG_COUNT
    XOR BH,BH

    CALL DECIMAL_OUTPUT
    CALL NEW_LINE

    MOV AH,09H
    LEA DX,R5
    INT 21H

    MOV BL,SKIP_COUNT
    XOR BH,BH

    CALL DECIMAL_OUTPUT
    CALL NEW_LINE

    MOV AH,09H
    LEA DX,R6
    INT 21H

    MOV BL,PERCENT
    XOR BH,BH

    CALL DECIMAL_OUTPUT

    MOV AH,09H
    LEA DX,R7
    INT 21H

    CALL NEW_LINE

    MOV AH,09H
    MOV DX,OFFSET MSG_D
    INT 21H

FLUSH_KEY:

    MOV AH,01H
    INT 16H

    JZ WAIT_DETAIL_KEY

    MOV AH,00H
    INT 16H
    JMP FLUSH_KEY

WAIT_DETAIL_KEY:

    MOV AH,00H
    INT 16H

    AND AL,5FH
    CMP AL,'D'
    JNE EXIT_PROGRAM

    CALL SHOW_DETAILS

ASK_AGAIN:

    MOV AH,09H
    LEA DX,R17
    INT 21H

FLUSH_AGAIN:

    MOV AH,01H
    INT 16H

    JZ WAIT_AGAIN_KEY

    MOV AH,00H
    INT 16H
    JMP FLUSH_AGAIN

WAIT_AGAIN_KEY:

    MOV AH,00H
    INT 16H

    AND AL,5FH
    CMP AL,'Y'
    JE RESTART
    CMP AL,'N'
    JE EXIT_PROGRAM
    JMP ASK_AGAIN

RESTART:

    MOV CUR_Q,0
    MOV TIME_UP,0
    MOV ANS_KEY,0
    MOV ELAPSED,0
    MOV CORRECT_COUNT,0
    MOV WRONG_COUNT,0
    MOV SKIP_COUNT,0
    MOV PERCENT,0

    XOR SI,SI

RESET_LOOP:

    MOV USER_ANS[SI],0
    INC SI
    CMP SI,10
    JB RESET_LOOP

    JMP START_QUIZ

EXIT_PROGRAM:

    CALL NEW_LINE

    MOV AH,09H
    LEA DX,R15
    INT 21H

    MOV AH,4CH
    INT 21H

MAIN ENDP

DISPLAY_QUESTION PROC

    MOV SI,CUR_Q
    SHL SI,1

    MOV DX,QOFF[SI]
    MOV AH,09H
    INT 21H

    RET

DISPLAY_QUESTION ENDP

DISPLAY_TIME PROC

    CALL CHECK_TIMER

    MOV AX,ELAPSED
    XOR DX,DX
    MOV CX,18

    DIV CX

    MOV BX,TOTAL_SECONDS
    SUB BX,AX
    JNS DT_OK

    XOR BX,BX

DT_OK:

    PUSH BX

    MOV AH,09H
    LEA DX,T1
    INT 21H

    POP BX
    CALL DECIMAL_OUTPUT

    MOV AH,09H
    LEA DX,T2
    INT 21H

    MOV DL,'['
    MOV AH,02H
    INT 21H

    MOV AX,BX
    SHR AX,3
    MOV CX,AX

    JCXZ DT_BAR_DONE

DT_BAR:

    MOV DL,'#'
    MOV AH,02H
    INT 21H

    LOOP DT_BAR

DT_BAR_DONE:

    MOV DL,']'
    MOV AH,02H
    INT 21H

    CALL NEW_LINE
    RET

DISPLAY_TIME ENDP

GET_ANSWER PROC

    MOV ANS_KEY,0

GA_LOOP:

    CALL CHECK_TIMER
    CMP TIME_UP,1
    JE GA_DONE

    MOV AH,01H
    INT 16H
    JZ GA_LOOP

    MOV AH,00H
    INT 16H
    AND AL,5FH

    CMP AL,'A'
    JB GA_INVALID
    CMP AL,'D'
    JBE GA_ANSWER
    CMP AL,'S'
    JE GA_ANSWER

    JMP GA_INVALID

GA_ANSWER:

    MOV ANS_KEY,AL

    MOV AH,09H
    LEA DX,SEL1
    INT 21H

    MOV DL,ANS_KEY
    MOV AH,02H
    INT 21H

    CALL NEW_LINE

GA_DONE:

    RET

GA_INVALID:

    MOV AH,09H
    LEA DX,INV1
    INT 21H

    CALL NEW_LINE
    JMP GA_LOOP

GET_ANSWER ENDP

CHECK_TIMER PROC

    MOV AH,00H
    INT 1AH

    MOV AX,DX
    SUB AX,START_TICKS

    MOV ELAPSED,AX
    CMP AX,TOTAL_TICKS

    JB CT_OK
    MOV TIME_UP,1

CT_OK:

    RET

CHECK_TIMER ENDP

CALC_RESULT PROC

    XOR DI,DI
    MOV CX,TOTAL_Q

CR_LOOP:

    MOV AL,USER_ANS[DI]
    CMP AL,0

    JE CR_SKIP
    MOV BL,CORRECT_ANS[DI]

    CMP AL,BL
    JE CR_CORRECT
    INC WRONG_COUNT

    JMP CR_NEXT

CR_CORRECT:

    INC CORRECT_COUNT
    JMP CR_NEXT

CR_SKIP:

    INC SKIP_COUNT

CR_NEXT:

    INC DI
    LOOP CR_LOOP

    MOV AL,CORRECT_COUNT
    XOR AH,AH

    MOV BL,100
    MUL BL
    MOV CX,TOTAL_Q

    XOR DX,DX
    DIV CX
    MOV PERCENT,AL

    RET

CALC_RESULT ENDP

SHOW_DETAILS PROC

    MOV AH,09H
    LEA DX,R9
    INT 21H

    CALL NEW_LINE

    XOR DI,DI

SD_LOOP:

    MOV AX,DI
    CMP AX,TOTAL_Q
    JAE SD_DONE

    MOV DL,'Q'
    MOV AH,02H
    INT 21H

    MOV BX,DI
    INC BX
    CALL DECIMAL_OUTPUT

    MOV AH,09H
    LEA DX,R10
    INT 21H

    MOV AL,USER_ANS[DI]
    CMP AL,0
    JNE SD_PRINT_ANS
    MOV DL,'-'

    JMP SD_PRINT_CHAR

SD_PRINT_ANS:

    MOV DL,AL

SD_PRINT_CHAR:

    MOV AH,02H
    INT 21H

    MOV AH,09H
    LEA DX,R16
    INT 21H

    MOV DL,CORRECT_ANS[DI]
    MOV AH,02H
    INT 21H

    MOV AH,09H
    LEA DX,R11
    INT 21H

    MOV AL,USER_ANS[DI]
    CMP AL,0
    JE SD_SKIPPED

    MOV BL,CORRECT_ANS[DI]
    CMP AL,BL
    JE SD_CORRECT

    MOV AH,09H
    LEA DX,R13
    INT 21H

    JMP SD_NEXT

SD_CORRECT:

    MOV AH,09H
    LEA DX,R12
    INT 21H

    JMP SD_NEXT

SD_SKIPPED:

    MOV AH,09H
    LEA DX,R14
    INT 21H

SD_NEXT:

    CALL NEW_LINE
    INC DI
    JMP SD_LOOP

SD_DONE:

    RET

SHOW_DETAILS ENDP

DECIMAL_OUTPUT PROC

    MOV AX,BX
    CMP AX,0
    JNE DO_START

    MOV DL,'0'
    MOV AH,02H
    INT 21H

    RET

DO_START:

    XOR SI,SI
    MOV CX,10

DO_DIVIDE:

    XOR DX,DX
    DIV CX
    PUSH DX
    INC SI
    CMP AX,0
    JNE DO_DIVIDE
    MOV CX,SI

DO_PRINT:

    POP DX
    ADD DL,30H
    MOV AH,02H
    INT 21H

    LOOP DO_PRINT
    RET

DECIMAL_OUTPUT ENDP

NEW_LINE PROC

    MOV AH,02H
    MOV DL,0DH
    INT 21H

    MOV DL,0AH
    INT 21H
    RET

NEW_LINE ENDP

END MAIN
