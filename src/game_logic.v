`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 09:13:15 AM
// Design Name: 
// Module Name: game_logic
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


module game_logic(
    input select,
    input clk,
    input reset,
    input [3:0]selected_square,//tells us which square we are on
    output reg [17:0] board_state //stores the value in each state
    );
    
    wire x_wins; //wire that stores the value of x_wins (goes high if x gets three in a row)
    wire o_wins; //wire that stores the value of o_wins (goes high if o gets three in a row)
    wire draw; //wire that stores the value of draw (goes high if the board is full and there is no winner)
    
    game_checker check(.board_state(board_state),.x_wins(x_wins),.o_wins(o_wins),.draw(draw)); //module used to check if the game is over 
    
    parameter x_turn = 1'b0; //makes the state for when it is x's turn
    parameter o_turn = 1'b1; //makes the state for when it is o's turn
    
    reg player_state; //stores the states in a register
    
    reg game_over;
    
    //if a square is empty its two bits get assigned 00
    //if a square has an x its two bits get assigned 01
    //if a square has an o its two bits get assigned 10
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin //reset board to be empty, the player turn to be x's turn and the game isn't over
            board_state <= 18'b0;
            player_state <= x_turn;
            game_over <= 1'b0;
        end
        else if (x_wins||o_wins||draw) begin //game_over goes high if there is a winner or if the board is full
           game_over <= 1'b1;
        end         
        else if (!game_over) begin 
            case (player_state)
                x_turn: begin 
                    if (select && selected_square <=8)begin //it's x's turn and select is pressed
                        if (board_state[selected_square*2 +: 2] == 2'b00) begin //got some help from ai with how to set up the if statement for the board
                            //multiplies the square that is selected by 2 and ups it by 2 bits so square 4 will be bits 4*2=8 and +2 will make it [9:8]
                            board_state[selected_square*2 +: 2] <= 2'b01; //places an x (01) in the spot of the selected square 
                            player_state <= o_turn;
                        end
                        else player_state <= x_turn; //if square selected is taken x can still select a different square
                    end
                end
                o_turn: begin
                    if (select && selected_square <=8) begin //it's o's turn and select is pressed
                        if (board_state[selected_square*2 +: 2] == 2'b00) begin
                            board_state[selected_square*2 +: 2] <= 2'b10; //places an o (10) in the spot of the selected square
                            player_state <= x_turn; 
                        end
                        else player_state <= o_turn; //if square selected is taken o can still select a different square
                    end
                end
                default: begin
                    player_state <= x_turn; //default the player turn to be x's turn
                end
            endcase    
        end
    end                                      

    
    
endmodule
