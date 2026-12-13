.MODEL SMALL ; Memory model SMALL: one code segment and one data segment
.STACK 100H ; Reserve 100H bytes of space for the stack
.DATA ; DATA segment starts: all messages and variables are here

    W1 DB 13,10,'::::::: QUIZ APPLICATION WITH TIMER :::::::$' ; W1 (Welcome Message 1): welcome screen message 1
    W2 DB 13,10,'Single User MCQ Quiz$' ; W2 (Welcome Message 2): welcome screen message 2
    W3 DB 13,10,'Total Questions: 10$' ; W3 (Welcome Message 3): welcome screen message 3
    W4 DB 13,10,'Total Time: 2 Minutes (One Overall Timer)$' ; W4 (Welcome Message 4): welcome screen message 4
    W5 DB 13,10,'Press A, B, C or D to answer a question.$' ; W5 (Welcome Message 5): welcome screen message 5
    W6 DB 13,10,'Press S to SKIP a question (Skip is permanent).$' ; W6 (Welcome Message 6): welcome screen message 6
    W7 DB 13,10,'Press any key to START the quiz...$' ; W7 (Welcome Message 7): welcome screen message 7

    Q1 DB 13,10,'Q1. What does the SHL instruction do?',13,10,'A. It shifts bits to the right',13,10,'B. It shifts bits to the left (value x 2)',13,10,'C. It adds two numbers',13,10,'D. It clears the memory',13,10,'$' ; Q1 (Question 1): question 1 and its 4 options (A, B, C, D)
    Q2 DB 13,10,'Q2. What is the Hexadecimal of Decimal 25?',13,10,'A. 19H',13,10,'B. 25H',13,10,'C. 1AH',13,10,'D. 21H',13,10,'$' ; Q2 (Question 2): question 2 and its 4 options (A, B, C, D)
    Q3 DB 13,10,'Q3. Which register does the LOOP instruction use as a counter?',13,10,'A. AX',13,10,'B. BX',13,10,'C. CX',13,10,'D. DX',13,10,'$' ; Q3 (Question 3): question 3 and its 4 options (A, B, C, D)
    Q4 DB 13,10,'Q4. Which interrupt is used for DOS services (input/output)?',13,10,'A. INT 10H',13,10,'B. INT 16H',13,10,'C. INT 1AH',13,10,'D. INT 21H',13,10,'$' ; Q4 (Question 4): question 4 and its 4 options (A, B, C, D)
    Q5 DB 13,10,'Q5. What are PROC and ENDP used for?',13,10,'A. To define a procedure',13,10,'B. To define an array',13,10,'C. To define a variable',13,10,'D. To run a loop',13,10,'$' ; Q5 (Question 5): question 5 and its 4 options (A, B, C, D)
    Q6 DB 13,10,'Q6. The AX register of 8086 is made of which two 8-bit registers?',13,10,'A. BL and BH',13,10,'B. AL and AH',13,10,'C. CL and CH',13,10,'D. DL and DH',13,10,'$' ; Q6 (Question 6): question 6 and its 4 options (A, B, C, D)
    Q7 DB 13,10,'Q7. Which instruction is mostly used after the CMP instruction?',13,10,'A. PUSH',13,10,'B. RET',13,10,'C. Conditional Jump (JE, JNE)',13,10,'D. MOV',13,10,'$' ; Q7 (Question 7): question 7 and its 4 options (A, B, C, D)
    Q8 DB 13,10,'Q8. What is the largest unsigned value that can be stored in one Byte?',13,10,'A. 255',13,10,'B. 127',13,10,'C. 256',13,10,'D. 100',13,10,'$' ; Q8 (Question 8): question 8 and its 4 options (A, B, C, D)
    Q9 DB 13,10,'Q9. What is INT 1AH used for?',13,10,'A. For keyboard input',13,10,'B. For printing on screen',13,10,'C. For BIOS Clock / System Time (ticks)',13,10,'D. For opening a file',13,10,'$' ; Q9 (Question 9): question 9 and its 4 options (A, B, C, D)
    Q10 DB 13,10,'Q10. Which register is used with the Stack in 8086?',13,10,'A. IP',13,10,'B. CS',13,10,'C. DS',13,10,'D. SP (Stack Pointer)',13,10,'$' ; Q10 (Question 10): question 10 and its 4 options (A, B, C, D)

    QOFF DW OFFSET Q1, OFFSET Q2, OFFSET Q3, OFFSET Q4, OFFSET Q5 ; QOFF (Question Offsets) array: addresses of Q1 to Q5 (each address is 2 bytes, so DW is used)
         DW OFFSET Q6, OFFSET Q7, OFFSET Q8, OFFSET Q9, OFFSET Q10 ; Second line of the QOFF array: addresses of Q6 to Q10
    CORRECT_ANS DB 'B','A','C','D','A','B','C','A','C','D' ; CORRECT_ANS (Correct Answers) array: answer key - B, A, C, D, A, B, C, A, C, D
    USER_ANS    DB 10 DUP(0) ; USER_ANS (User Answers) array: 10 places for user answers, all 0 (0 = not answered / skipped)

    TOTAL_Q       DW 10 ; TOTAL_Q (Total Questions): total questions = 10 (DW = word, 2 bytes)
    CUR_Q         DW 0 ; CUR_Q (Current Question): which question is running now (starts at 0)
    ANS_KEY       DB 0 ; ANS_KEY (Answer Key): the key pressed by the user is saved here temporarily
    START_TICKS   DW 0 ; START_TICKS (Start Ticks): clock ticks at quiz start are saved here
    ELAPSED       DW 0 ; ELAPSED (Elapsed Ticks): how many ticks have passed since the start
    TOTAL_TICKS   DW 2184 ; TOTAL_TICKS (Total Ticks): time limit = 2184 ticks (2 minutes x 18.2 ticks per second)
    TOTAL_SECONDS DW 120 ; TOTAL_SECONDS (Total Seconds): total seconds for Time Left on screen = 120
    TIME_UP       DB 0 ; TIME_UP (Time Up): time-over flag (0 = time remains, 1 = time is over)
    CORRECT_COUNT DB 0 ; CORRECT_COUNT (Correct Count): count of correct answers, starts at 0
    WRONG_COUNT   DB 0 ; WRONG_COUNT (Wrong Count): count of wrong answers, starts at 0
    SKIP_COUNT    DB 0 ; SKIP_COUNT (Skip Count): count of skipped questions, starts at 0
    PERCENT       DB 0 ; PERCENT (Percentage): percentage is saved here

    R1 DB 13,10,'::::::: TIME UP QUIZ AUTO-SUBMITTED :::::::$' ; R1 (Result Message 1 - Time Up heading): result/details screen message
    R2 DB 13,10,'::::::: QUIZ COMPLETED ::::::$' ; R2 (Result Message 2 - Quiz Completed heading): result/details screen message
    R3 DB 13,10,'Total Correct: $' ; R3 (Result Message 3 - Total Correct label): result/details screen message
    R4 DB 13,10,'Total Wrong: $' ; R4 (Result Message 4 - Total Wrong label): result/details screen message
    R5 DB 13,10,'Total Skipped: $' ; R5 (Result Message 5 - Total Skipped label): result/details screen message
    R6 DB 13,10,'Percentage: $' ; R6 (Result Message 6 - Percentage label): result/details screen message
    R7 DB 13,10,' %$' ; R7 (Result Message 7 - Percent sign text): result/details screen message
    MSG_D DB 13,10,'Press D to View Quiz Details, Any other key to Exit...$' ; MSG_D (Message Details): message instructing to press D for details
    R9 DB 13,10,'::::::: QUIZ DETAILS ::::::$' ; R9 (Result Message 9 - Quiz Details heading): result/details screen message
    R10 DB 13,10,' -> Your Answer: $' ; R10 (Result Message 10 - Your Answer label): result/details screen message
    R11 DB 13,10,' -> Status: $' ; R11 (Result Message 11 - Status label): result/details screen message
    R12 DB 'Correct$' ; R12 (Result Message 12 - Correct text): result/details screen message
    R13 DB 'Wrong$' ; R13 (Result Message 13 - Wrong text): result/details screen message
    R14 DB 'Skipped$' ; R14 (Result Message 14 - Skipped text): result/details screen message
    R15 DB 13,10,'::::::: THANK YOU QUIZ FINISHED :::::::$' ; R15 (Result Message 15 - Thank You heading): result/details screen message
    R16 DB ' -> Correct Answer: $' ; R16 (Result Message 16 - Correct Answer label): result/details screen message
    R17 DB 13,10,'Press Y to Start Quiz Again or Press N to Exit...$' ; R17 (Result Message 17 - Restart question): result/details screen message
    SEL1 DB 'You Selected: $' ; SEL1 (Selected 1): 'You Selected:' text
    INV1 DB 13,10,'Invalid Input! Press only A, B, C, D or S.$' ; INV1 (Invalid 1): warning message for an invalid key
    T1 DB 13,10,'Time Left: $' ; T1 (Time 1): 'Time Left:' label
    T2 DB ' Sec  $' ; T2 (Time 2): ' Sec ' text after the seconds

.CODE ; CODE segment starts: all instructions are here

MAIN PROC ; MAIN procedure starts - task: the whole program (main procedure)

    MOV AX,@DATA ; Load the data segment address into AX (@DATA)
    MOV DS,AX ; Set DS (Data Segment) to the data segment address

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W1 ; Load the address of W1 (Welcome Message 1) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W1 (Welcome Message 1) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W2 ; Load the address of W2 (Welcome Message 2) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W2 (Welcome Message 2) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W3 ; Load the address of W3 (Welcome Message 3) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W3 (Welcome Message 3) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W4 ; Load the address of W4 (Welcome Message 4) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W4 (Welcome Message 4) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W5 ; Load the address of W5 (Welcome Message 5) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W5 (Welcome Message 5) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W6 ; Load the address of W6 (Welcome Message 6) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W6 (Welcome Message 6) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,W7 ; Load the address of W7 (Welcome Message 7) into DX (for printing)
    INT 21H ; INT 21H (DOS): print W7 (Welcome Message 7) on screen

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL

START_QUIZ: ; Label: START_QUIZ (Start Quiz - quiz and timer start here)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 1AH ; INT 1AH (BIOS clock): get the current clock ticks in CX:DX
    MOV START_TICKS,DX ; Put DX in START_TICKS (Start ticks)

Q_LOOP: ; Label: Q_LOOP (Question Loop - this loop runs for every question)

    MOV AX,CUR_Q ; Put CUR_Q (Current Question number) in AX
    CMP AX,TOTAL_Q ; Compare: compare AX with TOTAL_Q (Total Questions) (the next jump decides based on this)
    JAE SUBMIT ; Jump: if above/equal, jump to SUBMIT (Submit - go to the result)

    CALL DISPLAY_QUESTION ; CALL: call the DISPLAY_QUESTION procedure - task: print the current question
    CALL DISPLAY_TIME ; CALL: call the DISPLAY_TIME procedure - task: print Time Left and the progress bar
    CALL GET_ANSWER ; CALL: call the GET_ANSWER procedure - task: get the user key (while the timer keeps running)

    CMP TIME_UP,1 ; Compare: compare TIME_UP (Time Up flag) with number 1 (the next jump decides based on this)
    JE SUBMIT ; Jump: if equal, jump to SUBMIT (Submit - go to the result)

    MOV SI,CUR_Q ; Put CUR_Q (Current Question number) in SI
    MOV AL,ANS_KEY ; Put ANS_KEY (Answer Key - key pressed by the user) in AL
    CMP AL,'S' ; Compare: compare the pressed the key with 'S' (Skip)

    JE Q_SKIP ; Jump: if equal, jump to Q_SKIP (Question Skip - skip part)
    MOV USER_ANS[SI],AL ; Save the user answer in USER_ANS (User Answers) at index SI (Source Index)
    JMP Q_NEXT ; Jump: unconditional jump to Q_NEXT (Question Next - go to the next question)

Q_SKIP: ; Label: Q_SKIP (Question Skip - skip part)

    MOV USER_ANS[SI],0 ; Save 0 here - this means the question was SKIPPED

Q_NEXT: ; Label: Q_NEXT (Question Next - go to the next question)

    INC CUR_Q ; INC: increase CUR_Q (Current Question number) by 1 - move to the next question
    JMP Q_LOOP ; Jump: unconditional jump to Q_LOOP (Question Loop - this loop runs for every question)

SUBMIT: ; Label: SUBMIT (Submit - go to the result)

    CALL CALC_RESULT ; CALL: call the CALC_RESULT procedure - task: count correct/wrong/skipped and the percentage

    CMP TIME_UP,1 ; Compare: compare TIME_UP (Time Up flag) with number 1 (the next jump decides based on this)
    JNE SHOW_SUMMARY ; Jump: if not equal, jump to SHOW_SUMMARY (Show Summary - show the result summary)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R1 ; Load the address of R1 (Result Message 1 - Time Up heading) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R1 (Result Message 1 - Time Up heading) on screen

    JMP SHOW_SUMMARY ; Jump: unconditional jump to SHOW_SUMMARY (Show Summary - show the result summary)

SHOW_SUMMARY: ; Label: SHOW_SUMMARY (Show Summary - show the result summary)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R2 ; Load the address of R2 (Result Message 2 - Quiz Completed heading) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R2 (Result Message 2 - Quiz Completed heading) on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R3 ; Load the address of R3 (Result Message 3 - Total Correct label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R3 (Result Message 3 - Total Correct label) on screen

    MOV BL,CORRECT_COUNT ; Put CORRECT_COUNT (Correct answer count) in BL
    XOR BH,BH ; XOR: clear BH to zero

    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal
    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R4 ; Load the address of R4 (Result Message 4 - Total Wrong label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R4 (Result Message 4 - Total Wrong label) on screen

    MOV BL,WRONG_COUNT ; Put WRONG_COUNT (Wrong answer count) in BL
    XOR BH,BH ; XOR: clear BH to zero

    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal
    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R5 ; Load the address of R5 (Result Message 5 - Total Skipped label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R5 (Result Message 5 - Total Skipped label) on screen

    MOV BL,SKIP_COUNT ; Put SKIP_COUNT (Skipped question count) in BL
    XOR BH,BH ; XOR: clear BH to zero

    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal
    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R6 ; Load the address of R6 (Result Message 6 - Percentage label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R6 (Result Message 6 - Percentage label) on screen

    MOV BL,PERCENT ; Put PERCENT (Percentage) in BL
    XOR BH,BH ; XOR: clear BH to zero

    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R7 ; Load the address of R7 (Result Message 7 - Percent sign text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R7 (Result Message 7 - Percent sign text) on screen

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    MOV DX,OFFSET MSG_D ; Load the address of MSG_D (Details message) into DX (for printing)
    INT 21H ; INT 21H (DOS): print MSG_D (Details message) on screen

FLUSH_KEY: ; Label: FLUSH_KEY (Flush Key - clear the keyboard buffer)

    MOV AH,01H ; Put service number 01H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): only check whether a key was pressed (no waiting)

    JZ WAIT_DETAIL_KEY ; Jump: if zero (buffer is empty), jump to WAIT_DETAIL_KEY (Wait Detail Key - wait for the D key)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL
    JMP FLUSH_KEY ; Jump: unconditional jump to FLUSH_KEY (Flush Key - clear the keyboard buffer)

WAIT_DETAIL_KEY: ; Label: WAIT_DETAIL_KEY (Wait Detail Key - wait for the D key)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL

    AND AL,5FH ; AND AL,5FH: convert a small letter to a capital letter (a -> A), so both work
    CMP AL,'D' ; Compare: compare the key with 'D' (Details)
    JNE EXIT_PROGRAM ; Jump: if not equal, jump to EXIT_PROGRAM (Exit Program - end the program)

    CALL SHOW_DETAILS ; CALL: call the SHOW_DETAILS procedure - task: print the details of all questions

ASK_AGAIN: ; Label: ASK_AGAIN (Ask Again - ask to play again)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R17 ; Load the address of R17 (Result Message 17 - Restart question) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R17 (Result Message 17 - Restart question) on screen

FLUSH_AGAIN: ; Label: FLUSH_AGAIN (Flush Again - clear buffer before Y/N)

    MOV AH,01H ; Put service number 01H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): only check whether a key was pressed (no waiting)

    JZ WAIT_AGAIN_KEY ; Jump: if zero (buffer is empty), jump to WAIT_AGAIN_KEY (Wait Again Key - wait for the Y/N key)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL
    JMP FLUSH_AGAIN ; Jump: unconditional jump to FLUSH_AGAIN (Flush Again - clear buffer before Y/N)

WAIT_AGAIN_KEY: ; Label: WAIT_AGAIN_KEY (Wait Again Key - wait for the Y/N key)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL

    AND AL,5FH ; AND AL,5FH: convert a small letter to a capital letter (a -> A), so both work
    CMP AL,'Y' ; Compare: compare the key with 'Y' (Yes - start again)
    JE RESTART ; Jump: if equal, jump to RESTART (Restart - reset everything and start again)
    CMP AL,'N' ; Compare: compare the key with 'N' (No - exit)
    JE EXIT_PROGRAM ; Jump: if equal, jump to EXIT_PROGRAM (Exit Program - end the program)
    JMP ASK_AGAIN ; Jump: unconditional jump to ASK_AGAIN (Ask Again - ask to play again)

RESTART: ; Label: RESTART (Restart - reset everything and start again)

    MOV CUR_Q,0 ; Put number 0 in CUR_Q (Current Question number)
    MOV TIME_UP,0 ; Put number 0 in TIME_UP (Time Up flag)
    MOV ANS_KEY,0 ; Put number 0 in ANS_KEY (Answer Key - key pressed by the user)
    MOV ELAPSED,0 ; Put number 0 in ELAPSED (Elapsed ticks)
    MOV CORRECT_COUNT,0 ; Put number 0 in CORRECT_COUNT (Correct answer count)
    MOV WRONG_COUNT,0 ; Put number 0 in WRONG_COUNT (Wrong answer count)
    MOV SKIP_COUNT,0 ; Put number 0 in SKIP_COUNT (Skipped question count)
    MOV PERCENT,0 ; Put number 0 in PERCENT (Percentage)

    XOR SI,SI ; XOR: clear SI (Source Index) to zero - index starts at 0

RESET_LOOP: ; Label: RESET_LOOP (Reset Loop - loop to clear USER_ANS)

    MOV USER_ANS[SI],0 ; Save 0 here - clear this answer for the new quiz
    INC SI ; INC: increase SI by 1 - next index
    CMP SI,10 ; Compare: compare SI (Source Index) with number 10 (the next jump decides based on this)
    JB RESET_LOOP ; Jump: if below, jump to RESET_LOOP (Reset Loop - loop to clear USER_ANS)

    JMP START_QUIZ ; Jump: unconditional jump to START_QUIZ (Start Quiz - quiz and timer start here)

EXIT_PROGRAM: ; Label: EXIT_PROGRAM (Exit Program - end the program)

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R15 ; Load the address of R15 (Result Message 15 - Thank You heading) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R15 (Result Message 15 - Thank You heading) on screen

    MOV AH,4CH ; Put service number 4CH in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): end the program and return to DOS

MAIN ENDP ; MAIN procedure ends

DISPLAY_QUESTION PROC ; DISPLAY_QUESTION procedure starts - task: print the current question

    MOV SI,CUR_Q ; Put CUR_Q (Current Question number) in SI
    SHL SI,1 ; SHL: shift SI left by 1 bit = value x2 (each address in QOFF is 2 bytes, so the index must be multiplied by 2)

    MOV DX,QOFF[SI] ; Load this question's address from QOFF (Question Offsets) into DX (for printing)
    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the question on screen

    RET ; RET: return from DISPLAY_QUESTION to where it was called from

DISPLAY_QUESTION ENDP ; DISPLAY_QUESTION procedure ends

DISPLAY_TIME PROC ; DISPLAY_TIME procedure starts - task: print Time Left and the progress bar

    CALL CHECK_TIMER ; CALL: call the CHECK_TIMER procedure - task: check the timer and set TIME_UP

    MOV AX,ELAPSED ; Put ELAPSED (Elapsed ticks) in AX
    XOR DX,DX ; XOR: clear DX to zero - needed before DIV (DIV divides DX:AX)
    MOV CX,18 ; Put number 18 in CX

    DIV CX ; DIV: divide ELAPSED ticks by 18 to get the elapsed seconds

    MOV BX,TOTAL_SECONDS ; Put TOTAL_SECONDS (Total Seconds = 120) in BX
    SUB BX,AX ; SUB: subtract elapsed seconds from TOTAL_SECONDS = remaining seconds (Time Left)
    JNS DT_OK ; Jump: if the result is not negative (sign flag clear), jump to DT_OK (Display Time OK - seconds are valid)

    XOR BX,BX ; XOR: clear BX to zero

DT_OK: ; Label: DT_OK (Display Time OK - seconds are valid)

    PUSH BX ; PUSH: save the value of BX on the stack (to take it back later)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,T1 ; Load the address of T1 (Time Left label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print T1 (Time Left label) on screen

    POP BX ; POP: take the value back from the stack into BX
    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,T2 ; Load the address of T2 (Sec text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print T2 (Sec text) on screen

    MOV DL,'[' ; Put character '[' in DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    MOV AX,BX ; Put BX in AX
    SHR AX,3 ; SHR: shift AX right by 3 bits = value /8 (to get the progress bar length)
    MOV CX,AX ; Put AX in CX

    JCXZ DT_BAR_DONE ; Jump: if CX is zero, jump to DT_BAR_DONE (Display Time Bar Done - bar complete)

DT_BAR: ; Label: DT_BAR (Display Time Bar - progress bar loop)

    MOV DL,'#' ; Put character '#' in DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    LOOP DT_BAR ; LOOP: decrease CX by 1, if not zero jump back to DT_BAR (Display Time Bar - progress bar loop)

DT_BAR_DONE: ; Label: DT_BAR_DONE (Display Time Bar Done - bar complete)

    MOV DL,']' ; Put character ']' in DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line
    RET ; RET: return from DISPLAY_TIME to where it was called from

DISPLAY_TIME ENDP ; DISPLAY_TIME procedure ends

GET_ANSWER PROC ; GET_ANSWER procedure starts - task: get the user key (while the timer keeps running)

    MOV ANS_KEY,0 ; Put number 0 in ANS_KEY (Answer Key - key pressed by the user)

GA_LOOP: ; Label: GA_LOOP (Get Answer Loop - loop waiting for the answer)

    CALL CHECK_TIMER ; CALL: call the CHECK_TIMER procedure - task: check the timer and set TIME_UP
    CMP TIME_UP,1 ; Compare: compare TIME_UP (Time Up flag) with number 1 (the next jump decides based on this)
    JE GA_DONE ; Jump: if equal, jump to GA_DONE (Get Answer Done - end of GET_ANSWER)

    MOV AH,01H ; Put service number 01H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): only check whether a key was pressed (no waiting)
    JZ GA_LOOP ; Jump: if zero (buffer is empty), jump to GA_LOOP (Get Answer Loop - loop waiting for the answer)

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 16H ; INT 16H (BIOS keyboard): wait for a key and get it in AL
    AND AL,5FH ; AND AL,5FH: convert a small letter to a capital letter (a -> A), so both work

    CMP AL,'A' ; Compare: compare AL with character 'A' (the next jump decides based on this)
    JB GA_INVALID ; Jump: if below, jump to GA_INVALID (Get Answer Invalid - invalid key)
    CMP AL,'D' ; Compare: compare the key with 'D' (option D)
    JBE GA_ANSWER ; Jump: if below/equal, jump to GA_ANSWER (Get Answer - valid key received)
    CMP AL,'S' ; Compare: compare the pressed the key with 'S' (Skip)
    JE GA_ANSWER ; Jump: if equal, jump to GA_ANSWER (Get Answer - valid key received)

    JMP GA_INVALID ; Jump: unconditional jump to GA_INVALID (Get Answer Invalid - invalid key)

GA_ANSWER: ; Label: GA_ANSWER (Get Answer - valid key received)

    MOV ANS_KEY,AL ; Put AL in ANS_KEY (Answer Key - key pressed by the user)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,SEL1 ; Load the address of SEL1 (Selected text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print SEL1 (Selected text) on screen

    MOV DL,ANS_KEY ; Put the key pressed by the user in DL (to show it on screen)
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

GA_DONE: ; Label: GA_DONE (Get Answer Done - end of GET_ANSWER)

    RET ; RET: return from GET_ANSWER to where it was called from

GA_INVALID: ; Label: GA_INVALID (Get Answer Invalid - invalid key)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,INV1 ; Load the address of INV1 (Invalid Input text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print INV1 (Invalid Input text) on screen

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line
    JMP GA_LOOP ; Jump: unconditional jump to GA_LOOP (Get Answer Loop - loop waiting for the answer)

GET_ANSWER ENDP ; GET_ANSWER procedure ends

CHECK_TIMER PROC ; CHECK_TIMER procedure starts - task: check the timer and set TIME_UP

    MOV AH,00H ; Put service number 00H in AH (for the next interrupt)
    INT 1AH ; INT 1AH (BIOS clock): get the current clock ticks in CX:DX

    MOV AX,DX ; Put DX in AX
    SUB AX,START_TICKS ; SUB: subtract START_TICKS from the current ticks = elapsed time (ELAPSED)

    MOV ELAPSED,AX ; Put AX in ELAPSED (Elapsed ticks)
    CMP AX,TOTAL_TICKS ; Compare: compare AX with TOTAL_TICKS (Total Ticks limit = 2184) (the next jump decides based on this)

    JB CT_OK ; Jump: if below, jump to CT_OK (Check Timer OK - time still remains)
    MOV TIME_UP,1 ; Put number 1 in TIME_UP (Time Up flag)

CT_OK: ; Label: CT_OK (Check Timer OK - time still remains)

    RET ; RET: return from CHECK_TIMER to where it was called from

CHECK_TIMER ENDP ; CHECK_TIMER procedure ends

CALC_RESULT PROC ; CALC_RESULT procedure starts - task: count correct/wrong/skipped and the percentage

    XOR DI,DI ; XOR: clear DI (Destination Index) to zero - index starts at 0
    MOV CX,TOTAL_Q ; Put TOTAL_Q (Total Questions) in CX

CR_LOOP: ; Label: CR_LOOP (Calc Result Loop - loop to count the result)

    MOV AL,USER_ANS[DI] ; Load the answer at index DI (Destination Index) from USER_ANS (User Answers) into AL
    CMP AL,0 ; Compare: compare AL with number 0 (the next jump decides based on this)

    JE CR_SKIP ; Jump: if equal, jump to CR_SKIP (Calc Result Skip - question was skipped)
    MOV BL,CORRECT_ANS[DI] ; Load this question's correct answer from CORRECT_ANS (Correct Answers) into BL

    CMP AL,BL ; Compare: compare AL with BL (the next jump decides based on this)
    JE CR_CORRECT ; Jump: if equal, jump to CR_CORRECT (Calc Result Correct - answer is correct)
    INC WRONG_COUNT ; INC: increase WRONG_COUNT (Wrong answer count) by 1

    JMP CR_NEXT ; Jump: unconditional jump to CR_NEXT (Calc Result Next - check the next question)

CR_CORRECT: ; Label: CR_CORRECT (Calc Result Correct - answer is correct)

    INC CORRECT_COUNT ; INC: increase CORRECT_COUNT (Correct answer count) by 1
    JMP CR_NEXT ; Jump: unconditional jump to CR_NEXT (Calc Result Next - check the next question)

CR_SKIP: ; Label: CR_SKIP (Calc Result Skip - question was skipped)

    INC SKIP_COUNT ; INC: increase SKIP_COUNT (Skipped question count) by 1

CR_NEXT: ; Label: CR_NEXT (Calc Result Next - check the next question)

    INC DI ; INC: increase DI by 1 - next index
    LOOP CR_LOOP ; LOOP: decrease CX by 1, if not zero jump back to CR_LOOP (Calc Result Loop - loop to count the result)

    MOV AL,CORRECT_COUNT ; Put CORRECT_COUNT (Correct answer count) in AL
    XOR AH,AH ; XOR: clear AH to zero

    MOV BL,100 ; Put number 100 in BL
    MUL BL ; MUL: multiply AL by 100 (for percentage: correct x 100)
    MOV CX,TOTAL_Q ; Put TOTAL_Q (Total Questions) in CX

    XOR DX,DX ; XOR: clear DX to zero - needed before DIV (DIV divides DX:AX)
    DIV CX ; DIV: divide (correct x 100) by TOTAL_Q = percentage
    MOV PERCENT,AL ; Put AL in PERCENT (Percentage)

    RET ; RET: return from CALC_RESULT to where it was called from

CALC_RESULT ENDP ; CALC_RESULT procedure ends

SHOW_DETAILS PROC ; SHOW_DETAILS procedure starts - task: print the details of all questions

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R9 ; Load the address of R9 (Result Message 9 - Quiz Details heading) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R9 (Result Message 9 - Quiz Details heading) on screen

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line

    XOR DI,DI ; XOR: clear DI (Destination Index) to zero - index starts at 0

SD_LOOP: ; Label: SD_LOOP (Show Details Loop - details loop)

    MOV AX,DI ; Put DI (Destination Index) in AX
    CMP AX,TOTAL_Q ; Compare: compare AX with TOTAL_Q (Total Questions) (the next jump decides based on this)
    JAE SD_DONE ; Jump: if above/equal, jump to SD_DONE (Show Details Done - details finished)

    MOV DL,'Q' ; Put character 'Q' in DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    MOV BX,DI ; Put DI (Destination Index) in BX
    INC BX ; INC: increase BX by 1 - to make the question number (index starts at 0, number starts at 1)
    CALL DECIMAL_OUTPUT ; CALL: call the DECIMAL_OUTPUT procedure - task: print the number in BX in decimal

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R10 ; Load the address of R10 (Result Message 10 - Your Answer label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R10 (Result Message 10 - Your Answer label) on screen

    MOV AL,USER_ANS[DI] ; Load the answer at index DI (Destination Index) from USER_ANS (User Answers) into AL
    CMP AL,0 ; Compare: compare AL with number 0 (the next jump decides based on this)
    JNE SD_PRINT_ANS ; Jump: if not equal, jump to SD_PRINT_ANS (Show Details Print Answer - print the answer)
    MOV DL,'-' ; Put character '-' in DL

    JMP SD_PRINT_CHAR ; Jump: unconditional jump to SD_PRINT_CHAR (Show Details Print Character - print the character)

SD_PRINT_ANS: ; Label: SD_PRINT_ANS (Show Details Print Answer - print the answer)

    MOV DL,AL ; Put AL in DL

SD_PRINT_CHAR: ; Label: SD_PRINT_CHAR (Show Details Print Character - print the character)

    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R16 ; Load the address of R16 (Result Message 16 - Correct Answer label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R16 (Result Message 16 - Correct Answer label) on screen

    MOV DL,CORRECT_ANS[DI] ; Load this question's correct answer from CORRECT_ANS (Correct Answers) into DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R11 ; Load the address of R11 (Result Message 11 - Status label) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R11 (Result Message 11 - Status label) on screen

    MOV AL,USER_ANS[DI] ; Load the answer at index DI (Destination Index) from USER_ANS (User Answers) into AL
    CMP AL,0 ; Compare: compare AL with number 0 (the next jump decides based on this)
    JE SD_SKIPPED ; Jump: if equal, jump to SD_SKIPPED (Show Details Skipped - status Skipped)

    MOV BL,CORRECT_ANS[DI] ; Load this question's correct answer from CORRECT_ANS (Correct Answers) into BL
    CMP AL,BL ; Compare: compare AL with BL (the next jump decides based on this)
    JE SD_CORRECT ; Jump: if equal, jump to SD_CORRECT (Show Details Correct - status Correct)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R13 ; Load the address of R13 (Result Message 13 - Wrong text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R13 (Result Message 13 - Wrong text) on screen

    JMP SD_NEXT ; Jump: unconditional jump to SD_NEXT (Show Details Next - next detail line)

SD_CORRECT: ; Label: SD_CORRECT (Show Details Correct - status Correct)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R12 ; Load the address of R12 (Result Message 12 - Correct text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R12 (Result Message 12 - Correct text) on screen

    JMP SD_NEXT ; Jump: unconditional jump to SD_NEXT (Show Details Next - next detail line)

SD_SKIPPED: ; Label: SD_SKIPPED (Show Details Skipped - status Skipped)

    MOV AH,09H ; Put service number 09H in AH (for the next interrupt)
    LEA DX,R14 ; Load the address of R14 (Result Message 14 - Skipped text) into DX (for printing)
    INT 21H ; INT 21H (DOS): print R14 (Result Message 14 - Skipped text) on screen

SD_NEXT: ; Label: SD_NEXT (Show Details Next - next detail line)

    CALL NEW_LINE ; CALL: call the NEW_LINE procedure - task: go to a new line
    INC DI ; INC: increase DI by 1 - next index
    JMP SD_LOOP ; Jump: unconditional jump to SD_LOOP (Show Details Loop - details loop)

SD_DONE: ; Label: SD_DONE (Show Details Done - details finished)

    RET ; RET: return from SHOW_DETAILS to where it was called from

SHOW_DETAILS ENDP ; SHOW_DETAILS procedure ends

DECIMAL_OUTPUT PROC ; DECIMAL_OUTPUT procedure starts - task: print the number in BX in decimal

    MOV AX,BX ; Put BX in AX
    CMP AX,0 ; Compare: compare AX with number 0 (the next jump decides based on this)
    JNE DO_START ; Jump: if not equal, jump to DO_START (Decimal Output Start - start printing the number)

    MOV DL,'0' ; Put character '0' in DL
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    RET ; RET: return from DECIMAL_OUTPUT to where it was called from

DO_START: ; Label: DO_START (Decimal Output Start - start printing the number)

    XOR SI,SI ; XOR: clear SI (Source Index) to zero - index starts at 0
    MOV CX,10 ; Put number 10 in CX

DO_DIVIDE: ; Label: DO_DIVIDE (Decimal Output Divide - loop to extract digits)

    XOR DX,DX ; XOR: clear DX to zero - needed before DIV (DIV divides DX:AX)
    DIV CX ; DIV: divide the number by 10 - the remainder (DX) is one digit
    PUSH DX ; PUSH: save the remainder (digit) in DX on the stack
    INC SI ; INC: increase SI by 1 - next index
    CMP AX,0 ; Compare: compare AX with number 0 (the next jump decides based on this)
    JNE DO_DIVIDE ; Jump: if not equal, jump to DO_DIVIDE (Decimal Output Divide - loop to extract digits)
    MOV CX,SI ; Put SI (Source Index) in CX

DO_PRINT: ; Label: DO_PRINT (Decimal Output Print - loop to print digits)

    POP DX ; POP: take one digit back from the stack into DX (digits came out reversed, now they print in correct order)
    ADD DL,30H ; ADD: add 30H to DL so the digit (0-9) becomes a character (0 -> "0", 7 -> "7")
    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    LOOP DO_PRINT ; LOOP: decrease CX by 1, if not zero jump back to DO_PRINT (Decimal Output Print - loop to print digits)
    RET ; RET: return from DECIMAL_OUTPUT to where it was called from

DECIMAL_OUTPUT ENDP ; DECIMAL_OUTPUT procedure ends

NEW_LINE PROC ; NEW_LINE procedure starts - task: go to a new line

    MOV AH,02H ; Put service number 02H in AH (for the next interrupt)
    MOV DL,0DH ; Put 0DH in DL
    INT 21H ; INT 21H (DOS): print the single character in DL on screen

    MOV DL,0AH ; Put 0AH in DL
    INT 21H ; INT 21H (DOS): print the single character in DL on screen
    RET ; RET: return from NEW_LINE to where it was called from

NEW_LINE ENDP ; NEW_LINE procedure ends

END MAIN ; End of program; the program starts from MAIN
