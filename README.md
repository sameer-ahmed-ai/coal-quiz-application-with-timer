# Quiz Application with Timer — EMU8086 Assembly

A single-user MCQ quiz written in **8086 Assembly language** for my Computer
Organization & Assembly Language (COAL) course project, built and run in **EMU8086**.

![Quiz Application with Timer](screenshots/coal-quiz.png)

## Features

- 10 fixed MCQs on COAL topics (SHL, LOOP, interrupts, registers and more)
- One overall **2-minute timer** for the whole quiz
  - Time is read from the BIOS tick counter with `INT 1AH` (2184 ticks = 2 minutes)
  - The timer keeps running continuously while you answer
- **Non-blocking keyboard input** with `INT 16H` polling, so the timer never pauses
  while waiting for a key
- Press **A / B / C / D** to answer, **S** to skip a question (skip is permanent)
- Invalid keys are handled — the quiz asks again instead of crashing
- **Auto-submit** when time expires
- Result summary: correct, wrong and skipped counts, percentage, and a
  **View Quiz Details** screen showing every question with your answer and the correct answer
- Restart option to play again

## How the code is organised

- Questions, correct answers and user answers are stored in **arrays**
  (`QOFF`, `CORRECT_ANS`, `USER_ANS`)
- 9 procedures including `MAIN` — display, input polling, timer check,
  result calculation and details view are separate `PROC`s linked with `CALL`
  and shared variables

## Files

| File | What it is |
|---|---|
| `quiz_application_with_timer.asm` | Final project code |
| `quiz_application_with_timer_commented.asm` | Same code with a comment on every line, including full forms of all short label/variable names |

## How to run

1. Open **EMU8086**
2. Open `quiz_application_with_timer.asm`
3. Click **Emulate**, then **Run**
4. Press any key to start the quiz

## Author

**Sameer Ahmed** — BS Artificial Intelligence, Arid University, Rawalpindi ·
[LinkedIn](https://www.linkedin.com/in/sameer-ahmed-75111a359/)
