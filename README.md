# Multi Subject Quiz Application with Timer (EMU8086 Assembly)

![Quiz Menu](screenshots/quiz-menu-screenshot.png)

A console quiz application written in 8086 Assembly for the Computer Organization & Assembly Language (COAL) course project at Barani Institute of Information Technology (BIIT).

## Features

- **Student name entry** with validation: minimum 3 letters, letters and spaces only. Empty, short, numeric or symbol names are rejected.
- **Quiz menu** with three subjects:
  1. Computer Quiz
  2. Cyber Quiz
  3. COAL Quiz
- **10 questions per quiz** (30 questions in total), each with four options (A–D).
- **1 minute 30 seconds timer** per quiz, using BIOS timer ticks (`INT 1AH`, 1638 ticks = 90 seconds).
- **No skip option:** only A, B, C or D moves to the next question. Invalid keys are rejected while the timer keeps running (non-blocking keyboard polling with `INT 16H`).
- **Multiple attempts:** after finishing one quiz, the student can attempt another subject. An already attempted quiz cannot be retaken.
- **Details screen:** press D to view the student name, attempted quizzes, per-quiz correct/wrong/skipped-due-to-time counts, percentage, question-wise answers and overall progress.

## Files

| File | Description |
| --- | --- |
| `quiz_application_with_timer.asm` | Main source code |
| `quiz_application_with_timer_commented.asm` | Same code with explanatory comments |

## How to Run

1. Open the `.asm` file in **EMU8086**.
2. Assemble and run the program.
3. Enter your name, choose a quiz from the menu and answer with keys A–D before the timer ends.

## Concepts Used

- BIOS interrupts: `INT 1AH` (timer ticks), `INT 16H` (keyboard polling)
- DOS interrupts: `INT 21H` (string input/output)
- Arrays for questions, answer keys, user answers and per-quiz progress
- Procedures, loops, conditional jumps and input validation

## Author

**Sameer Ahmed** — BS Artificial Intelligence, BIIT Rawalpindi
GitHub: [sameer-ahmed-ai](https://github.com/sameer-ahmed-ai)
