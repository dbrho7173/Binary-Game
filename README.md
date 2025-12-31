BINARY GAME - USER MANUAL

Table of Contents
    1. Overview
    2. Game Description
    3. How to Play
        a. How to use MARS (MIPS options)
        b. Playing the Game
            i. Enter Your Answer When Prompted
            ii. Receive Immediate Feedback
            iii. Continuing The Game
    4. Game Rules
        a. Perma-death system
        b. Valid input ranges
        c. Invalid input
    5. Level Progression
    6. Winning The Game
    7. To Restart The Game
    8. Using Sound Effects
-------------------------------------------------------------------------------------
OVERVIEW=================================================================

The Binary game (perma-death version) is designed to help players practice
converting between binary and decimal numbers. The purpose of the game being
a perma-death version challenges the user to maintain a perfect streak and
practice on having a high accuracy of correctness as the game presents more
questions.

—---------------------------------------------------------------------------------------------------------
GAME DESCRIPTION=========================================================

The Binary Game contains levels from 1 to 10, where each level presents a
series of randomly generated problems (binary-to-decimal or decimal-to-binary)
for the user to answer correctly. One wrong answer ends the game!
KEY FEATURES:
    - 10 potentially challenging levels
    - Random problem generation
    - Perma-death gameplay
    - Mario-themed sounds effects
    - Visual game board display
    - Restart option after the game ends

—---------------------------------------------------------------------------------------------------------
HOW TO PLAY==============================================================

In order to run this program, make sure you have downloaded the MARS RISC
ASSEMBLER/SIMULATOR and have Java downloaded on your platform. You
should also have all the files downloaded that are needed to run the program.
The Files are:
    - main.asm
    - game_board_generator.asm
    - validating_bin_to_dec.asm
    - validating_dec_to_bin.asm
    - sound_effects.asm
    - sysCalls.asm

HOW TO USE MARS (MIPS OPTIONS)===========================================

When opening the MARS Mips Simulator, PRESS FILE tab at the top and CLICK
OPEN, then select and open all the files that were listed above. For preference,
open main.asm first and then open the remaining files.
You should now see 6 files opened on your screen.
To play the game, make sure you are on the main.asm file.
Then at the top, next to FILE, CLICK RUN and then CLICK ASSEMBLE or F3.

PLAYING THE GAME=========================================================

A Welcome screen will appear with ASCII art. The game will automatically start at
Level 1. A problem board will appear, showing either:
    - 8 binary digits to convert to decimal
    - A decimal number to convert to binary

1. Enter Your Answer When Prompted
    FOR BINARY TO DECIMAL QUESTIONS
        - You will be presented 8 binary digits.
        - To answer the question, enter an integer from 1 - 255, then
          press enter.
    FOR DECIMAL TO BINARY QUESTIONS
        - You will be presented a decimal and question marks in 8
          boxes for you to answer in binary format.
        - To answer the question, make sure to enter an 8-bit binary
          number with no spaces or underscores ( _ ).
2. Receive Immediate Feedback
    FOR ANSWERS YOU’VE ANSWERED CORRECTLY
        - You will receive a positive feedback message such as “Good
          Job” or “Nice”
        - There will be a mario coin-sound that will play, it will sound like
          “bling!” and the next question will appear or you will move on
          to the next level
    FOR ANSWERS YOU’VE ANSWERED INCORRECTLY
        - The game will end when you’ve either answered a question
          incorrectly or your answer was written in an invalid format.
        - You will receive an error message such as “Invalid Input” or
          “Incorrect!”
        - The game will display a game-over screen and a
          mario-defeat-sound will play.
3. Continuing The Game
        - When you have completed a level, there will be a message that says
          “Level Complete!”
        - If the game is over, there will be a restart option where the game will
          ask the user if they would like to start the game again.
        - In order to restart you must enter a character then press the
          enter key, otherwise, if you would like to quit then just press
         the enter key
—---------------------------------------------------------------------------------------------------------
GAME RULES===============================================================

Perma-Death System
    - One mistake ends the game - there are no second changes during the
      level
    - You must answer ALL problems in a level correctly to advance
    - If you answer incorrectly, the game ends and displays your final score
Valid Input Ranges
    - DECIMAL NUMBERS: 0 to 255 ( 8-bit range )
    - BINARY NUMBERS: Exactly 8 digits ( only 0s and 1s )
Invalid Input
    ANY OF THE FOLLOWING WILL RESULT IN AN INCORRECT ANSWER
        - Decimal numbers outside the 0-255 range
        - Binary strings with fewer or more than 8 digits
        - Binary strings containing characters other than 0 and 1
        - Non-numeric input when a number is expected
—---------------------------------------------------------------------------------------------------------
LEVEL PROGRESSION========================================================

The game consists of 10 levels with increasing difficult:
Level 1 = 1 problem
Level 2 = 2 problems
Level 3 = 3 problems
…
…
Level 10 = 10 problems
After completing all the problems in the level:
    - A “Level Complete” Message appears
    - You automatically advance to the next level
—---------------------------------------------------------------------------------------------------------
WINNING THE GAME=========================================================

If you complete all 10 levels:
    1. “CONGRATULATIONS!” message appears
    2. Victory sound plays (Mario-themed ascending melody)
    3. The program ends automatically
—---------------------------------------------------------------------------------------------------------
TO RESTART THE GAME======================================================

To Restart The Game:
    - Type any character (letter, number, symbol) and press ENTER
    - The game restarts from level 1
To Quit:
    - Just press ENTER without typing anything
    - The program terminates
—---------------------------------------------------------------------------------------------------------
USING SOUND EFFECTS======================================================

The game features Mario-theme MIDI Sound Effects:
COIN SOUND (Correct Answer)
    - Two Quick Notes (B -> E)
    - Cheerful and Rewarding
DEFEAT SOUND (Game Over)
    - Descending Melody
    - Classic “Game-Over” feel
VICTORY SOUND (COMPLETE ALL 10 LEVELS)
    - Triumphant Ascending melody
    - Celebrates your achievement