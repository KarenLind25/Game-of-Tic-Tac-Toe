`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 09:14:16 AM
// Design Name: 
// Module Name: game_checker
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module game_checker(
    input [17:0]board_state,
    
    output reg x_wins, //high when x has three in a row
    output reg o_wins, //high when o has three in a row
    output reg draw //high when the board is full
    );
    
    always @(*) begin
        //default all outputs to 0 before checking the board
        x_wins = 1'b0;
        o_wins = 1'b0;
        draw = 1'b0;
        
        //check for all possible winning boards for x
        //3 horizontal rows, 3 vertical rows and 2 diagonal rows
        //a value of 2'b01 represents x on the board
        if ((board_state[1:0] == 2'b01 && board_state[3:2] == 2'b01 && board_state[5:4] == 2'b01) ||
    
            (board_state[7:6] == 2'b01 && board_state[9:8] == 2'b01 && board_state[11:10] == 2'b01) ||
    
            (board_state[13:12] == 2'b01 && board_state[15:14] == 2'b01 && board_state[17:16] == 2'b01) ||
    
            (board_state[1:0] == 2'b01 && board_state[7:6] == 2'b01 && board_state[13:12] == 2'b01) ||
    
            (board_state[3:2] == 2'b01 && board_state[9:8] == 2'b01 && board_state[15:14] == 2'b01) ||
    
            (board_state[5:4] == 2'b01 && board_state[11:10] == 2'b01 && board_state[17:16] == 2'b01) ||
    
            (board_state[1:0] == 2'b01 && board_state[9:8] == 2'b01 && board_state[17:16] == 2'b01) ||
    
            (board_state[5:4] == 2'b01 && board_state[9:8] == 2'b01 && board_state[13:12] == 2'b01))
            x_wins = 1'b1;
        //check for all possible winning boards for o
        //3 horizontal rows, 3 vertical rows and 2 diagonal rows
        //a value of 2'b10 represents o on the board
        else if ((board_state[1:0] == 2'b10 && board_state[3:2] == 2'b10 && board_state[5:4] == 2'b10) ||
    
            (board_state[7:6] == 2'b10 && board_state[9:8] == 2'b10 && board_state[11:10] == 2'b10) ||
    
            (board_state[13:12] == 2'b10 && board_state[15:14] == 2'b10 && board_state[17:16] == 2'b10) ||
    
            (board_state[1:0] == 2'b10 && board_state[7:6] == 2'b10 && board_state[13:12] == 2'b10 ) ||
    
            (board_state[3:2] == 2'b10 && board_state[9:8] == 2'b10 && board_state[15:14] == 2'b10) ||
    
            (board_state[5:4] == 2'b10 && board_state[11:10] == 2'b10 && board_state[17:16] == 2'b10) ||
    
            (board_state[1:0] == 2'b10 && board_state[9:8] == 2'b10 && board_state[17:16] == 2'b10) ||
    
            (board_state[5:4] == 2'b10 && board_state[9:8] == 2'b10 && board_state[13:12] == 2'b10))
            o_wins = 1'b1;
        //checks if the board is full and neither x nor o has won
        //A square is occupied if it has a value of 2'b01 or 2'b10
        else if (
            board_state[1:0] != 2'b00 &&
            
            board_state[3:2] != 2'b00 &&
            
            board_state[5:4] != 2'b00 &&
            
            board_state[7:6] != 2'b00 &&
            
            board_state[9:8] != 2'b00 &&
            
            board_state[11:10] != 2'b00 &&
            
            board_state[13:12] != 2'b00 &&
            
            board_state[15:14] != 2'b00 &&
            
            board_state[17:16] != 2'b00 &&
            
            !x_wins &&
            
            !o_wins
            )
            draw = 1'b1;
    end
    
endmodule
