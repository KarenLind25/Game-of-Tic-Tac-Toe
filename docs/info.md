<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works
My project is a game of TicTacToe where the goal is to get either 3 x's or o's in a row.The game is displayed on a VGA screen by using a VGA controller that creates the horizontal and vertical synchronization signal.

Players need three input buttons to control the game. The next and prev buttons move the cursor around the board and select places an x or an o based on which players' turn it is.

The button controller and debouncer take the signals from the physical push buttons and turn them into clean signals for other modules. The game logic stores the board, keeps track of whose turn it is, places x's and o's, determines if the game has been won/the board is full.

The VGA renderer displays the grid, initials, cursor, and x's and o's

## How to test

Connect the VGA monitor and use the 25Mhz clock. Apply power and reset the FPGA. Use the buttons to move around the board and select a square. Take turns and verify that x and o appear every other turn and in the correct square. Test different boards and see if the correct winning combinations appear.

buttons:
ui_in[0]: select
ui_in[1]: next
ui_in[3]: prev

## External hardware
- VGA monitor and cable
- TinyTapeout FPGA and development board
- 4 push button PMOD
- VGA PMOD

