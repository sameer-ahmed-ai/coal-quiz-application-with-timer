.MODEL SMALL ; Memory model SMALL: ek code segment aur ek data segment
.STACK 100H ; Stack ke liye 100H bytes jagah rakhi
.DATA ; DATA segment shuru: saare messages aur variables yahan hain

    W1 DB 13,10,'::::::: QUIZ APPLICATION WITH TIMER :::::::$' ; W1 (Welcome Message 1): welcome screen ka message 1
    W2 DB 13,10,'Single User MCQ Quiz$' ; W2 (Welcome Message 2): welcome screen ka message 2
    W3 DB 13,10,'Total Questions: 10$' ; W3 (Welcome Message 3): welcome screen ka message 3
    W4 DB 13,10,'Total Time: 2 Minutes (One Overall Timer)$' ; W4 (Welcome Message 4): welcome screen ka message 4
    W5 DB 13,10,'Press A, B, C or D to answer a question.$' ; W5 (Welcome Message 5): welcome screen ka message 5
    W6 DB 13,10,'Press S to SKIP a question (Skip is permanent).$' ; W6 (Welcome Message 6): welcome screen ka message 6
    W7 DB 13,10,'Press any key to START the quiz...$' ; W7 (Welcome Message 7): welcome screen ka message 7

    Q1 DB 13,10,'Q1. What does the SHL instruction do?',13,10,'A. It shifts bits to the right',13,10,'B. It shifts bits to the left (value x 2)',13,10,'C. It adds two numbers',13,10,'D. It clears the memory',13,10,'$' ; Q1 (Question 1): sawal 1 aur us ke 4 options (A, B, C, D)
    Q2 DB 13,10,'Q2. What is the Hexadecimal of Decimal 25?',13,10,'A. 19H',13,10,'B. 25H',13,10,'C. 1AH',13,10,'D. 21H',13,10,'$' ; Q2 (Question 2): sawal 2 aur us ke 4 options (A, B, C, D)
    Q3 DB 13,10,'Q3. Which register does the LOOP instruction use as a counter?',13,10,'A. AX',13,10,'B. BX',13,10,'C. CX',13,10,'D. DX',13,10,'$' ; Q3 (Question 3): sawal 3 aur us ke 4 options (A, B, C, D)
    Q4 DB 13,10,'Q4. Which interrupt is used for DOS services (input/output)?',13,10,'A. INT 10H',13,10,'B. INT 16H',13,10,'C. INT 1AH',13,10,'D. INT 21H',13,10,'$' ; Q4 (Question 4): sawal 4 aur us ke 4 options (A, B, C, D)
    Q5 DB 13,10,'Q5. What are PROC and ENDP used for?',13,10,'A. To define a procedure',13,10,'B. To define an array',13,10,'C. To define a variable',13,10,'D. To run a loop',13,10,'$' ; Q5 (Question 5): sawal 5 aur us ke 4 options (A, B, C, D)
    Q6 DB 13,10,'Q6. The AX register of 8086 is made of which two 8-bit registers?',13,10,'A. BL and BH',13,10,'B. AL and AH',13,10,'C. CL and CH',13,10,'D. DL and DH',13,10,'$' ; Q6 (Question 6): sawal 6 aur us ke 4 options (A, B, C, D)
    Q7 DB 13,10,'Q7. Which instruction is mostly used after the CMP instruction?',13,10,'A. PUSH',13,10,'B. RET',13,10,'C. Conditional Jump (JE, JNE)',13,10,'D. MOV',13,10,'$' ; Q7 (Question 7): sawal 7 aur us ke 4 options (A, B, C, D)
    Q8 DB 13,10,'Q8. What is the largest unsigned value that can be stored in one Byte?',13,10,'A. 255',13,10,'B. 127',13,10,'C. 256',13,10,'D. 100',13,10,'$' ; Q8 (Question 8): sawal 8 aur us ke 4 options (A, B, C, D)
    Q9 DB 13,10,'Q9. What is INT 1AH used for?',13,10,'A. For keyboard input',13,10,'B. For printing on screen',13,10,'C. For BIOS Clock / System Time (ticks)',13,10,'D. For opening a file',13,10,'$' ; Q9 (Question 9): sawal 9 aur us ke 4 options (A, B, C, D)
    Q10 DB 13,10,'Q10. Which register is used with the Stack in 8086?',13,10,'A. IP',13,10,'B. CS',13,10,'C. DS',13,10,'D. SP (Stack Pointer)',13,10,'$' ; Q10 (Question 10): sawal 10 aur us ke 4 options (A, B, C, D)

    QOFF DW OFFSET Q1, OFFSET Q2, OFFSET Q3, OFFSET Q4, OFFSET Q5 ; QOFF (Question Offsets) array: Q1 se Q5 ke addresses (har address 2 bytes, is liye DW)
         DW OFFSET Q6, OFFSET Q7, OFFSET Q8, OFFSET Q9, OFFSET Q10 ; QOFF array ki dusri line: Q6 se Q10 ke addresses
    CORRECT_ANS DB 'B','A','C','D','A','B','C','A','C','D' ; CORRECT_ANS (Correct Answers) array: sahi jawabon ki key - B, A, C, D, A, B, C, A, C, D
    USER_ANS    DB 10 DUP(0) ; USER_ANS (User Answers) array: user ke jawabon ke liye 10 jagah, sab mein 0 (0 = jawab nahi diya / skip)

    TOTAL_Q       DW 10 ; TOTAL_Q (Total Questions): kul sawal = 10 (DW = word, 2 bytes)
    CUR_Q         DW 0 ; CUR_Q (Current Question): ab konsa sawal chal raha hai (0 se shuru)
    ANS_KEY       DB 0 ; ANS_KEY (Answer Key): user ki dabayi hui key yahan temporary save hoti hai
    START_TICKS   DW 0 ; START_TICKS: quiz start honay par clock ke ticks yahan save honge
    ELAPSED       DW 0 ; ELAPSED: start ke baad kitne ticks guzar gaye
    TOTAL_TICKS   DW 2184 ; TOTAL_TICKS: time ki had = 2184 ticks (2 minutes x 18.2 ticks per second)
    TOTAL_SECONDS DW 120 ; TOTAL_SECONDS: screen par Time Left ke liye kul seconds = 120
    TIME_UP       DB 0 ; TIME_UP: time khatam honay ka flag (0 = time baqi, 1 = time khatam)
    CORRECT_COUNT DB 0 ; CORRECT_COUNT: sahi jawabon ki ginti, shuru mein 0
    WRONG_COUNT   DB 0 ; WRONG_COUNT (Ghalat jawabon ki ginti): welcome screen ka message RONG_COUNT
    SKIP_COUNT    DB 0 ; SKIP_COUNT: skip kiye gaye sawalon ki ginti, shuru mein 0
    PERCENT       DB 0 ; PERCENT (Percentage): percentage yahan save hogi

    R1 DB 13,10,'::::::: TIME UP QUIZ AUTO-SUBMITTED :::::::$' ; R1 (Result Message 1 - Time Up heading): result/details screen ka message
    R2 DB 13,10,'::::::: QUIZ COMPLETED ::::::$' ; R2 (Result Message 2 - Quiz Completed heading): result/details screen ka message
    R3 DB 13,10,'Total Correct: $' ; R3 (Result Message 3 - Total Correct label): result/details screen ka message
    R4 DB 13,10,'Total Wrong: $' ; R4 (Result Message 4 - Total Wrong label): result/details screen ka message
    R5 DB 13,10,'Total Skipped: $' ; R5 (Result Message 5 - Total Skipped label): result/details screen ka message
    R6 DB 13,10,'Percentage: $' ; R6 (Result Message 6 - Percentage label): result/details screen ka message
    R7 DB 13,10,' %$' ; R7 (Result Message 7 - Percent sign wala text): result/details screen ka message
    MSG_D DB 13,10,'Press D to View Quiz Details, Any other key to Exit...$' ; MSG_D (Message Details): D dabane ki hidayat wala message
    R9 DB 13,10,'::::::: QUIZ DETAILS ::::::$' ; R9 (Result Message 9 - Quiz Details heading): result/details screen ka message
    R10 DB 13,10,' -> Your Answer: $' ; R10 (Result Message 10 - Your Answer label): result/details screen ka message
    R11 DB 13,10,' -> Status: $' ; R11 (Result Message 11 - Status label): result/details screen ka message
    R12 DB 'Correct$' ; R12 (Result Message 12 - Correct text): result/details screen ka message
    R13 DB 'Wrong$' ; R13 (Result Message 13 - Wrong text): result/details screen ka message
    R14 DB 'Skipped$' ; R14 (Result Message 14 - Skipped text): result/details screen ka message
    R15 DB 13,10,'::::::: THANK YOU QUIZ FINISHED :::::::$' ; R15 (Result Message 15 - Thank You heading): result/details screen ka message
    R16 DB ' -> Correct Answer: $' ; R16 (Result Message 16 - Correct Answer label): result/details screen ka message
    R17 DB 13,10,'Press Y to Start Quiz Again or Press N to Exit...$' ; R17 (Result Message 17 - Restart wala sawal): result/details screen ka message
    SEL1 DB 'You Selected: $' ; SEL1 (Selected 1): 'You Selected:' wala text
    INV1 DB 13,10,'Invalid Input! Press only A, B, C, D or S.$' ; INV1 (Invalid 1): ghalat key par warning wala message
    T1 DB 13,10,'Time Left: $' ; T1 (Time 1): 'Time Left:' wala label
    T2 DB ' Sec  $' ; T2 (Time 2): seconds ke baad ' Sec ' wala text

.CODE ; CODE segment shuru: saari instructions yahan hain

MAIN PROC ; MAIN procedure shuru - kaam: poora program (main procedure)

    MOV AX,@DATA ; Data segment ka address AX mein liya (@DATA)
    MOV DS,AX ; DS (Data Segment) ko data segment ke address par set kiya

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W1 ; W1 (Welcome Message 1) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W1 (Welcome Message 1) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W2 ; W2 (Welcome Message 2) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W2 (Welcome Message 2) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W3 ; W3 (Welcome Message 3) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W3 (Welcome Message 3) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W4 ; W4 (Welcome Message 4) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W4 (Welcome Message 4) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W5 ; W5 (Welcome Message 5) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W5 (Welcome Message 5) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W6 ; W6 (Welcome Message 6) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W6 (Welcome Message 6) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,W7 ; W7 (Welcome Message 7) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): W7 (Welcome Message 7) screen par print karo

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo

START_QUIZ: ; Label: START_QUIZ (Start Quiz - yahan se quiz aur timer shuru)

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 1AH ; INT 1AH (BIOS clock): ab ke clock ticks CX:DX mein lo
    MOV START_TICKS,DX ; DX ko START_TICKS (Start ke Ticks) mein rakha

Q_LOOP: ; Label: Q_LOOP (Question Loop - har sawal ke liye ye loop chalta hai)

    MOV AX,CUR_Q ; CUR_Q (Current Question number) ko AX mein rakha
    CMP AX,TOTAL_Q ; Compare: AX ko TOTAL_Q (Total Questions) se compare karo (agli jump is par faisla karegi)
    JAE SUBMIT ; Jump: agar bara ya barabar ho (above/equal) to SUBMIT (Submit - result ke liye jana) par jao

    CALL DISPLAY_QUESTION ; CALL: DISPLAY_QUESTION procedure ko bulaya - kaam: current sawal print karna
    CALL DISPLAY_TIME ; CALL: DISPLAY_TIME procedure ko bulaya - kaam: Time Left aur progress bar print karna
    CALL GET_ANSWER ; CALL: GET_ANSWER procedure ko bulaya - kaam: user ki key lena (timer chalte hue)

    CMP TIME_UP,1 ; Compare: TIME_UP (Time Up flag) ko number 1 se compare karo (agli jump is par faisla karegi)
    JE SUBMIT ; Jump: agar barabar ho (equal) to SUBMIT (Submit - result ke liye jana) par jao

    MOV SI,CUR_Q ; CUR_Q (Current Question number) ko SI mein rakha
    MOV AL,ANS_KEY ; ANS_KEY (Answer Key - jo key user ne dabayi) ko AL mein rakha
    CMP AL,'S' ; Compare: dabayi hui key ko 'S' (Skip) se compare karo

    JE Q_SKIP ; Jump: agar barabar ho (equal) to Q_SKIP (Question Skip - skip wala hissa) par jao
    MOV USER_ANS[SI],AL ; User ka jawab USER_ANS (User Answers) mein SI (Source Index) wali jagah par save kiya
    JMP Q_NEXT ; Jump: baghair shart Q_NEXT (Question Next - aglay sawal par jana) par jao

Q_SKIP: ; Label: Q_SKIP (Question Skip - skip wala hissa)

    MOV USER_ANS[SI],0 ; Is jagah 0 save kiya - matlab ye sawal SKIP hua

Q_NEXT: ; Label: Q_NEXT (Question Next - aglay sawal par jana)

    INC CUR_Q ; INC: CUR_Q (Current Question number) ki value 1 barha do - aglay sawal par
    JMP Q_LOOP ; Jump: baghair shart Q_LOOP (Question Loop - har sawal ke liye ye loop chalta hai) par jao

SUBMIT: ; Label: SUBMIT (Submit - result ke liye jana)

    CALL CALC_RESULT ; CALL: CALC_RESULT procedure ko bulaya - kaam: correct/wrong/skipped aur percentage ginna

    CMP TIME_UP,1 ; Compare: TIME_UP (Time Up flag) ko number 1 se compare karo (agli jump is par faisla karegi)
    JNE SHOW_SUMMARY ; Jump: agar barabar na ho (not equal) to SHOW_SUMMARY (Show Summary - result ki summary dikhana) par jao

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R1 ; R1 (Result Message 1 - Time Up heading) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R1 (Result Message 1 - Time Up heading) screen par print karo

    JMP SHOW_SUMMARY ; Jump: baghair shart SHOW_SUMMARY (Show Summary - result ki summary dikhana) par jao

SHOW_SUMMARY: ; Label: SHOW_SUMMARY (Show Summary - result ki summary dikhana)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R2 ; R2 (Result Message 2 - Quiz Completed heading) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R2 (Result Message 2 - Quiz Completed heading) screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R3 ; R3 (Result Message 3 - Total Correct label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R3 (Result Message 3 - Total Correct label) screen par print karo

    MOV BL,CORRECT_COUNT ; CORRECT_COUNT (Sahi jawabon ki ginti) ko BL mein rakha
    XOR BH,BH ; XOR: BH ko zero kar do (saaf kar do)

    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna
    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R4 ; R4 (Result Message 4 - Total Wrong label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R4 (Result Message 4 - Total Wrong label) screen par print karo

    MOV BL,WRONG_COUNT ; WRONG_COUNT (Ghalat jawabon ki ginti) ko BL mein rakha
    XOR BH,BH ; XOR: BH ko zero kar do (saaf kar do)

    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna
    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R5 ; R5 (Result Message 5 - Total Skipped label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R5 (Result Message 5 - Total Skipped label) screen par print karo

    MOV BL,SKIP_COUNT ; SKIP_COUNT (Skip kiye gaye sawalon ki ginti) ko BL mein rakha
    XOR BH,BH ; XOR: BH ko zero kar do (saaf kar do)

    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna
    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R6 ; R6 (Result Message 6 - Percentage label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R6 (Result Message 6 - Percentage label) screen par print karo

    MOV BL,PERCENT ; PERCENT (Percentage) ko BL mein rakha
    XOR BH,BH ; XOR: BH ko zero kar do (saaf kar do)

    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R7 ; R7 (Result Message 7 - Percent sign wala text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R7 (Result Message 7 - Percent sign wala text) screen par print karo

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    MOV DX,OFFSET MSG_D ; MSG_D (Details wala Message) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): MSG_D (Details wala Message) screen par print karo

FLUSH_KEY: ; Label: FLUSH_KEY (Flush Key - keyboard buffer saaf karna)

    MOV AH,01H ; AH mein service number 01H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): sirf check karo key ayi hai ya nahi (wait nahi)

    JZ WAIT_DETAIL_KEY ; Jump: agar zero ho (buffer khaali ho) to WAIT_DETAIL_KEY (Wait Detail Key - D wali key ka wait) par jao

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo
    JMP FLUSH_KEY ; Jump: baghair shart FLUSH_KEY (Flush Key - keyboard buffer saaf karna) par jao

WAIT_DETAIL_KEY: ; Label: WAIT_DETAIL_KEY (Wait Detail Key - D wali key ka wait)

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo

    AND AL,5FH ; AND AL,5FH: chhoti letter ko bari letter bana do (a -> A), taake dono chalain
    CMP AL,'D' ; Compare: key ko 'D' (Details) se compare karo
    JNE EXIT_PROGRAM ; Jump: agar barabar na ho (not equal) to EXIT_PROGRAM (Exit Program - program khatam) par jao

    CALL SHOW_DETAILS ; CALL: SHOW_DETAILS procedure ko bulaya - kaam: saare sawalon ki details print karna

ASK_AGAIN: ; Label: ASK_AGAIN (Ask Again - dobara khelo ge? poochna)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R17 ; R17 (Result Message 17 - Restart wala sawal) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R17 (Result Message 17 - Restart wala sawal) screen par print karo

FLUSH_AGAIN: ; Label: FLUSH_AGAIN (Flush Again - Y/N se pehle buffer saaf)

    MOV AH,01H ; AH mein service number 01H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): sirf check karo key ayi hai ya nahi (wait nahi)

    JZ WAIT_AGAIN_KEY ; Jump: agar zero ho (buffer khaali ho) to WAIT_AGAIN_KEY (Wait Again Key - Y/N wali key ka wait) par jao

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo
    JMP FLUSH_AGAIN ; Jump: baghair shart FLUSH_AGAIN (Flush Again - Y/N se pehle buffer saaf) par jao

WAIT_AGAIN_KEY: ; Label: WAIT_AGAIN_KEY (Wait Again Key - Y/N wali key ka wait)

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo

    AND AL,5FH ; AND AL,5FH: chhoti letter ko bari letter bana do (a -> A), taake dono chalain
    CMP AL,'Y' ; Compare: key ko 'Y' (Yes - dobara shuru) se compare karo
    JE RESTART ; Jump: agar barabar ho (equal) to RESTART (Restart - sab reset karke dobara shuru) par jao
    CMP AL,'N' ; Compare: key ko 'N' (No - exit) se compare karo
    JE EXIT_PROGRAM ; Jump: agar barabar ho (equal) to EXIT_PROGRAM (Exit Program - program khatam) par jao
    JMP ASK_AGAIN ; Jump: baghair shart ASK_AGAIN (Ask Again - dobara khelo ge? poochna) par jao

RESTART: ; Label: RESTART (Restart - sab reset karke dobara shuru)

    MOV CUR_Q,0 ; number 0 ko CUR_Q (Current Question number) mein rakha
    MOV TIME_UP,0 ; number 0 ko TIME_UP (Time Up flag) mein rakha
    MOV ANS_KEY,0 ; number 0 ko ANS_KEY (Answer Key - jo key user ne dabayi) mein rakha
    MOV ELAPSED,0 ; number 0 ko ELAPSED (Guzre hue Ticks) mein rakha
    MOV CORRECT_COUNT,0 ; number 0 ko CORRECT_COUNT (Sahi jawabon ki ginti) mein rakha
    MOV WRONG_COUNT,0 ; number 0 ko WRONG_COUNT (Ghalat jawabon ki ginti) mein rakha
    MOV SKIP_COUNT,0 ; number 0 ko SKIP_COUNT (Skip kiye gaye sawalon ki ginti) mein rakha
    MOV PERCENT,0 ; number 0 ko PERCENT (Percentage) mein rakha

    XOR SI,SI ; XOR: SI (Source Index) ko zero kar do - index 0 se shuru

RESET_LOOP: ; Label: RESET_LOOP (Reset Loop - USER_ANS saaf karne wala loop)

    MOV USER_ANS[SI],0 ; Is jagah 0 save kiya - matlab ye sawal SKIP hua
    INC SI ; INC: SI ki value 1 barha do - agla index
    CMP SI,10 ; Compare: SI (Source Index) ko number 10 se compare karo (agli jump is par faisla karegi)
    JB RESET_LOOP ; Jump: agar chhota ho (below) to RESET_LOOP (Reset Loop - USER_ANS saaf karne wala loop) par jao

    JMP START_QUIZ ; Jump: baghair shart START_QUIZ (Start Quiz - yahan se quiz aur timer shuru) par jao

EXIT_PROGRAM: ; Label: EXIT_PROGRAM (Exit Program - program khatam)

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R15 ; R15 (Result Message 15 - Thank You heading) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R15 (Result Message 15 - Thank You heading) screen par print karo

    MOV AH,4CH ; AH mein service number 4CH rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): program khatam karke DOS par wapas jao

MAIN ENDP ; MAIN procedure khatam

DISPLAY_QUESTION PROC ; DISPLAY_QUESTION procedure shuru - kaam: current sawal print karna

    MOV SI,CUR_Q ; CUR_Q (Current Question number) ko SI mein rakha
    SHL SI,1 ; SHL: SI ko 1 bit left shift = value x2 (QOFF mein har address 2 bytes ka hai, is liye index ko x2 karna parta hai)

    MOV DX,QOFF[SI] ; QOFF (Question Offsets) se is sawal ka address DX mein liya (print karne ke liye)
    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): sawal screen par print karo

    RET ; RET: DISPLAY_QUESTION se wapas wahan jao jahan se CALL hua tha

DISPLAY_QUESTION ENDP ; DISPLAY_QUESTION procedure khatam

DISPLAY_TIME PROC ; DISPLAY_TIME procedure shuru - kaam: Time Left aur progress bar print karna

    CALL CHECK_TIMER ; CALL: CHECK_TIMER procedure ko bulaya - kaam: timer check karna aur TIME_UP set karna

    MOV AX,ELAPSED ; ELAPSED (Guzre hue Ticks) ko AX mein rakha
    XOR DX,DX ; XOR: DX ko zero kar do - DIV se pehle zaroori hai (DIV, DX:AX ko divide karta hai)
    MOV CX,18 ; number 18 ko CX mein rakha

    DIV CX ; DIV: ELAPSED ticks ko 18 se divide karo taake guzre hue seconds mil jayein

    MOV BX,TOTAL_SECONDS ; TOTAL_SECONDS (Total Seconds = 120) ko BX mein rakha
    SUB BX,AX ; SUB: TOTAL_SECONDS mein se guzre seconds minus karo = bache hue seconds (Time Left)
    JNS DT_OK ; Jump: agar result negative na ho (sign flag clear) to DT_OK (Display Time OK - seconds theek hain) par jao

    XOR BX,BX ; XOR: BX ko zero kar do (saaf kar do)

DT_OK: ; Label: DT_OK (Display Time OK - seconds theek hain)

    PUSH BX ; PUSH: BX ki value stack par save kar do (baad mein wapas lene ke liye)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,T1 ; T1 (Time Left wala label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): T1 (Time Left wala label) screen par print karo

    POP BX ; POP: stack se value wapas BX mein le lo
    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,T2 ; T2 (Sec wala text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): T2 (Sec wala text) screen par print karo

    MOV DL,'[' ; character '[' ko DL mein rakha
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    MOV AX,BX ; BX ko AX mein rakha
    SHR AX,3 ; SHR: AX ko 3 bits right shift = value /8 (progress bar ki lambai nikaalne ke liye)
    MOV CX,AX ; AX ko CX mein rakha

    JCXZ DT_BAR_DONE ; Jump: agar CX zero ho to DT_BAR_DONE (Display Time Bar Done - bar mukammal) par jao

DT_BAR: ; Label: DT_BAR (Display Time Bar - progress bar ka loop)

    MOV DL,'#' ; character '#' ko DL mein rakha
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    LOOP DT_BAR ; LOOP: CX ko 1 kam karo, zero na ho to DT_BAR (Display Time Bar - progress bar ka loop) par wapas jao

DT_BAR_DONE: ; Label: DT_BAR_DONE (Display Time Bar Done - bar mukammal)

    MOV DL,']' ; character ']' ko DL mein rakha
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana
    RET ; RET: DISPLAY_TIME se wapas wahan jao jahan se CALL hua tha

DISPLAY_TIME ENDP ; DISPLAY_TIME procedure khatam

GET_ANSWER PROC ; GET_ANSWER procedure shuru - kaam: user ki key lena (timer chalte hue)

    MOV ANS_KEY,0 ; number 0 ko ANS_KEY (Answer Key - jo key user ne dabayi) mein rakha

GA_LOOP: ; Label: GA_LOOP (Get Answer Loop - jawab ke wait wala loop)

    CALL CHECK_TIMER ; CALL: CHECK_TIMER procedure ko bulaya - kaam: timer check karna aur TIME_UP set karna
    CMP TIME_UP,1 ; Compare: TIME_UP (Time Up flag) ko number 1 se compare karo (agli jump is par faisla karegi)
    JE GA_DONE ; Jump: agar barabar ho (equal) to GA_DONE (Get Answer Done - GET_ANSWER khatam) par jao

    MOV AH,01H ; AH mein service number 01H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): sirf check karo key ayi hai ya nahi (wait nahi)
    JZ GA_LOOP ; Jump: agar zero ho (buffer khaali ho) to GA_LOOP (Get Answer Loop - jawab ke wait wala loop) par jao

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 16H ; INT 16H (BIOS keyboard): key ka wait karo aur key AL mein lo
    AND AL,5FH ; AND AL,5FH: chhoti letter ko bari letter bana do (a -> A), taake dono chalain

    CMP AL,'A' ; Compare: AL ko character 'A' se compare karo (agli jump is par faisla karegi)
    JB GA_INVALID ; Jump: agar chhota ho (below) to GA_INVALID (Get Answer Invalid - ghalat key) par jao
    CMP AL,'D' ; Compare: key ko 'D' (Details) se compare karo
    JBE GA_ANSWER ; Jump: agar chhota ya barabar ho (below/equal) to GA_ANSWER (Get Answer - sahi key mil gayi) par jao
    CMP AL,'S' ; Compare: dabayi hui key ko 'S' (Skip) se compare karo
    JE GA_ANSWER ; Jump: agar barabar ho (equal) to GA_ANSWER (Get Answer - sahi key mil gayi) par jao

    JMP GA_INVALID ; Jump: baghair shart GA_INVALID (Get Answer Invalid - ghalat key) par jao

GA_ANSWER: ; Label: GA_ANSWER (Get Answer - sahi key mil gayi)

    MOV ANS_KEY,AL ; AL ko ANS_KEY (Answer Key - jo key user ne dabayi) mein rakha

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,SEL1 ; SEL1 (Selected wala text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): SEL1 (Selected wala text) screen par print karo

    MOV DL,ANS_KEY ; User ki dabayi hui key DL mein rakhi (screen par dikhane ke liye)
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

GA_DONE: ; Label: GA_DONE (Get Answer Done - GET_ANSWER khatam)

    RET ; RET: GET_ANSWER se wapas wahan jao jahan se CALL hua tha

GA_INVALID: ; Label: GA_INVALID (Get Answer Invalid - ghalat key)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,INV1 ; INV1 (Invalid Input wala text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): INV1 (Invalid Input wala text) screen par print karo

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana
    JMP GA_LOOP ; Jump: baghair shart GA_LOOP (Get Answer Loop - jawab ke wait wala loop) par jao

GET_ANSWER ENDP ; GET_ANSWER procedure khatam

CHECK_TIMER PROC ; CHECK_TIMER procedure shuru - kaam: timer check karna aur TIME_UP set karna

    MOV AH,00H ; AH mein service number 00H rakha (aglay interrupt ke liye)
    INT 1AH ; INT 1AH (BIOS clock): ab ke clock ticks CX:DX mein lo

    MOV AX,DX ; DX ko AX mein rakha
    SUB AX,START_TICKS ; SUB: ab ke ticks mein se START_TICKS minus karo = guzra hua time (ELAPSED)

    MOV ELAPSED,AX ; AX ko ELAPSED (Guzre hue Ticks) mein rakha
    CMP AX,TOTAL_TICKS ; Compare: AX ko TOTAL_TICKS (Total Ticks limit = 2184) se compare karo (agli jump is par faisla karegi)

    JB CT_OK ; Jump: agar chhota ho (below) to CT_OK (Check Timer OK - abhi time baqi hai) par jao
    MOV TIME_UP,1 ; number 1 ko TIME_UP (Time Up flag) mein rakha

CT_OK: ; Label: CT_OK (Check Timer OK - abhi time baqi hai)

    RET ; RET: CHECK_TIMER se wapas wahan jao jahan se CALL hua tha

CHECK_TIMER ENDP ; CHECK_TIMER procedure khatam

CALC_RESULT PROC ; CALC_RESULT procedure shuru - kaam: correct/wrong/skipped aur percentage ginna

    XOR DI,DI ; XOR: DI (Destination Index) ko zero kar do - index 0 se shuru
    MOV CX,TOTAL_Q ; TOTAL_Q (Total Questions) ko CX mein rakha

CR_LOOP: ; Label: CR_LOOP (Calc Result Loop - result ginne wala loop)

    MOV AL,USER_ANS[DI] ; USER_ANS (User Answers) se index DI (Destination Index) wala jawab AL mein liya
    CMP AL,0 ; Compare: AL ko number 0 se compare karo (agli jump is par faisla karegi)

    JE CR_SKIP ; Jump: agar barabar ho (equal) to CR_SKIP (Calc Result Skip - sawal skip tha) par jao
    MOV BL,CORRECT_ANS[DI] ; CORRECT_ANS (Correct Answers) se is sawal ka sahi jawab BL mein liya

    CMP AL,BL ; Compare: AL ko BL se compare karo (agli jump is par faisla karegi)
    JE CR_CORRECT ; Jump: agar barabar ho (equal) to CR_CORRECT (Calc Result Correct - jawab sahi) par jao
    INC WRONG_COUNT ; INC: WRONG_COUNT (Ghalat jawabon ki ginti) ki value 1 barha do

    JMP CR_NEXT ; Jump: baghair shart CR_NEXT (Calc Result Next - agla sawal check karo) par jao

CR_CORRECT: ; Label: CR_CORRECT (Calc Result Correct - jawab sahi)

    INC CORRECT_COUNT ; INC: CORRECT_COUNT (Sahi jawabon ki ginti) ki value 1 barha do
    JMP CR_NEXT ; Jump: baghair shart CR_NEXT (Calc Result Next - agla sawal check karo) par jao

CR_SKIP: ; Label: CR_SKIP (Calc Result Skip - sawal skip tha)

    INC SKIP_COUNT ; INC: SKIP_COUNT (Skip kiye gaye sawalon ki ginti) ki value 1 barha do

CR_NEXT: ; Label: CR_NEXT (Calc Result Next - agla sawal check karo)

    INC DI ; INC: DI ki value 1 barha do - agla index
    LOOP CR_LOOP ; LOOP: CX ko 1 kam karo, zero na ho to CR_LOOP (Calc Result Loop - result ginne wala loop) par wapas jao

    MOV AL,CORRECT_COUNT ; CORRECT_COUNT (Sahi jawabon ki ginti) ko AL mein rakha
    XOR AH,AH ; XOR: AH ko zero kar do (saaf kar do)

    MOV BL,100 ; number 100 ko BL mein rakha
    MUL BL ; MUL: AL ko 100 se multiply karo (percentage ke liye: correct x 100)
    MOV CX,TOTAL_Q ; TOTAL_Q (Total Questions) ko CX mein rakha

    XOR DX,DX ; XOR: DX ko zero kar do - DIV se pehle zaroori hai (DIV, DX:AX ko divide karta hai)
    DIV CX ; DIV: (correct x 100) ko TOTAL_Q se divide karo = percentage
    MOV PERCENT,AL ; AL ko PERCENT (Percentage) mein rakha

    RET ; RET: CALC_RESULT se wapas wahan jao jahan se CALL hua tha

CALC_RESULT ENDP ; CALC_RESULT procedure khatam

SHOW_DETAILS PROC ; SHOW_DETAILS procedure shuru - kaam: saare sawalon ki details print karna

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R9 ; R9 (Result Message 9 - Quiz Details heading) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R9 (Result Message 9 - Quiz Details heading) screen par print karo

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana

    XOR DI,DI ; XOR: DI (Destination Index) ko zero kar do - index 0 se shuru

SD_LOOP: ; Label: SD_LOOP (Show Details Loop - details wala loop)

    MOV AX,DI ; DI (Destination Index) ko AX mein rakha
    CMP AX,TOTAL_Q ; Compare: AX ko TOTAL_Q (Total Questions) se compare karo (agli jump is par faisla karegi)
    JAE SD_DONE ; Jump: agar bara ya barabar ho (above/equal) to SD_DONE (Show Details Done - details khatam) par jao

    MOV DL,'Q' ; character 'Q' ko DL mein rakha
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    MOV BX,DI ; DI (Destination Index) ko BX mein rakha
    INC BX ; INC: BX ki value 1 barha do - sawal ka number banane ke liye (index 0 hai, number 1 se)
    CALL DECIMAL_OUTPUT ; CALL: DECIMAL_OUTPUT procedure ko bulaya - kaam: BX mein rakha number decimal mein print karna

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R10 ; R10 (Result Message 10 - Your Answer label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R10 (Result Message 10 - Your Answer label) screen par print karo

    MOV AL,USER_ANS[DI] ; USER_ANS (User Answers) se index DI (Destination Index) wala jawab AL mein liya
    CMP AL,0 ; Compare: AL ko number 0 se compare karo (agli jump is par faisla karegi)
    JNE SD_PRINT_ANS ; Jump: agar barabar na ho (not equal) to SD_PRINT_ANS (Show Details Print Answer - jawab print karo) par jao
    MOV DL,'-' ; character '-' ko DL mein rakha

    JMP SD_PRINT_CHAR ; Jump: baghair shart SD_PRINT_CHAR (Show Details Print Character - character print karo) par jao

SD_PRINT_ANS: ; Label: SD_PRINT_ANS (Show Details Print Answer - jawab print karo)

    MOV DL,AL ; AL ko DL mein rakha

SD_PRINT_CHAR: ; Label: SD_PRINT_CHAR (Show Details Print Character - character print karo)

    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R16 ; R16 (Result Message 16 - Correct Answer label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R16 (Result Message 16 - Correct Answer label) screen par print karo

    MOV DL,CORRECT_ANS[DI] ; CORRECT_ANS (Correct Answers) se is sawal ka sahi jawab DL mein liya
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R11 ; R11 (Result Message 11 - Status label) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R11 (Result Message 11 - Status label) screen par print karo

    MOV AL,USER_ANS[DI] ; USER_ANS (User Answers) se index DI (Destination Index) wala jawab AL mein liya
    CMP AL,0 ; Compare: AL ko number 0 se compare karo (agli jump is par faisla karegi)
    JE SD_SKIPPED ; Jump: agar barabar ho (equal) to SD_SKIPPED (Show Details Skipped - status Skipped) par jao

    MOV BL,CORRECT_ANS[DI] ; CORRECT_ANS (Correct Answers) se is sawal ka sahi jawab BL mein liya
    CMP AL,BL ; Compare: AL ko BL se compare karo (agli jump is par faisla karegi)
    JE SD_CORRECT ; Jump: agar barabar ho (equal) to SD_CORRECT (Show Details Correct - status Correct) par jao

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R13 ; R13 (Result Message 13 - Wrong text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R13 (Result Message 13 - Wrong text) screen par print karo

    JMP SD_NEXT ; Jump: baghair shart SD_NEXT (Show Details Next - agli detail line) par jao

SD_CORRECT: ; Label: SD_CORRECT (Show Details Correct - status Correct)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R12 ; R12 (Result Message 12 - Correct text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R12 (Result Message 12 - Correct text) screen par print karo

    JMP SD_NEXT ; Jump: baghair shart SD_NEXT (Show Details Next - agli detail line) par jao

SD_SKIPPED: ; Label: SD_SKIPPED (Show Details Skipped - status Skipped)

    MOV AH,09H ; AH mein service number 09H rakha (aglay interrupt ke liye)
    LEA DX,R14 ; R14 (Result Message 14 - Skipped text) ka address DX mein liya (print karne ke liye)
    INT 21H ; INT 21H (DOS): R14 (Result Message 14 - Skipped text) screen par print karo

SD_NEXT: ; Label: SD_NEXT (Show Details Next - agli detail line)

    CALL NEW_LINE ; CALL: NEW_LINE procedure ko bulaya - kaam: nayi line par jana
    INC DI ; INC: DI ki value 1 barha do - agla index
    JMP SD_LOOP ; Jump: baghair shart SD_LOOP (Show Details Loop - details wala loop) par jao

SD_DONE: ; Label: SD_DONE (Show Details Done - details khatam)

    RET ; RET: SHOW_DETAILS se wapas wahan jao jahan se CALL hua tha

SHOW_DETAILS ENDP ; SHOW_DETAILS procedure khatam

DECIMAL_OUTPUT PROC ; DECIMAL_OUTPUT procedure shuru - kaam: BX mein rakha number decimal mein print karna

    MOV AX,BX ; BX ko AX mein rakha
    CMP AX,0 ; Compare: AX ko number 0 se compare karo (agli jump is par faisla karegi)
    JNE DO_START ; Jump: agar barabar na ho (not equal) to DO_START (Decimal Output Start - number print shuru) par jao

    MOV DL,'0' ; character '0' ko DL mein rakha
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    RET ; RET: DECIMAL_OUTPUT se wapas wahan jao jahan se CALL hua tha

DO_START: ; Label: DO_START (Decimal Output Start - number print shuru)

    XOR SI,SI ; XOR: SI (Source Index) ko zero kar do - index 0 se shuru
    MOV CX,10 ; number 10 ko CX mein rakha

DO_DIVIDE: ; Label: DO_DIVIDE (Decimal Output Divide - digits nikaalne wala loop)

    XOR DX,DX ; XOR: DX ko zero kar do - DIV se pehle zaroori hai (DIV, DX:AX ko divide karta hai)
    DIV CX ; DIV: number ko 10 se divide karo - remainder (DX) ek digit hai
    PUSH DX ; PUSH: DX mein rakha remainder (digit) stack par save kar do
    INC SI ; INC: SI ki value 1 barha do - agla index
    CMP AX,0 ; Compare: AX ko number 0 se compare karo (agli jump is par faisla karegi)
    JNE DO_DIVIDE ; Jump: agar barabar na ho (not equal) to DO_DIVIDE (Decimal Output Divide - digits nikaalne wala loop) par jao
    MOV CX,SI ; SI (Source Index) ko CX mein rakha

DO_PRINT: ; Label: DO_PRINT (Decimal Output Print - digits print karne wala loop)

    POP DX ; POP: stack se ek digit wapas DX mein lo (digits ultay mile thay, ab seedhay order mein ayenge)
    ADD DL,30H ; ADD: DL mein 30H add karo taake digit (0-9) character ban jaye (0 -> "0", 7 -> "7")
    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    LOOP DO_PRINT ; LOOP: CX ko 1 kam karo, zero na ho to DO_PRINT (Decimal Output Print - digits print karne wala loop) par wapas jao
    RET ; RET: DECIMAL_OUTPUT se wapas wahan jao jahan se CALL hua tha

DECIMAL_OUTPUT ENDP ; DECIMAL_OUTPUT procedure khatam

NEW_LINE PROC ; NEW_LINE procedure shuru - kaam: nayi line par jana

    MOV AH,02H ; AH mein service number 02H rakha (aglay interrupt ke liye)
    MOV DL,0DH ; 0DH ko DL mein rakha
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo

    MOV DL,0AH ; 0AH ko DL mein rakha
    INT 21H ; INT 21H (DOS): DL wala ek character screen par print karo
    RET ; RET: NEW_LINE se wapas wahan jao jahan se CALL hua tha

NEW_LINE ENDP ; NEW_LINE procedure khatam

END MAIN ; Program ka end; program MAIN se shuru hoga
