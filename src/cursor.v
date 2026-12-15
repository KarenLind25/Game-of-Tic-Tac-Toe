`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 02:34:13 PM
// Design Name: 
// Module Name: cursor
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


module cursor(
    input clk,
    input reset,
    input next_pulse,
    input prev_pulse,
    output reg [3:0] cursorp
    );

    reg [3:0] state;//create a register for the state machine
    reg [3:0] nextstate; //stores the value of the next state
    //give the states values that can be interpreted
    parameter S0 = 4'd0; //top left corner
    parameter S1 = 4'd1; //middle top
    parameter S2 = 4'd2; //top right corner
    parameter S3 = 4'd3; //middle left
    parameter S4 = 4'd4; //middle 
    parameter S5 = 4'd5; //middle right
    parameter S6 = 4'd6; //bottom left corner
    parameter S7 = 4'd7; //bottom middle
    parameter S8 = 4'd8; //bottom right corner
    
    //flip flop that updates the current state on each rising clock edge
    always @(posedge clk) begin
         if (reset)
            state<=S0; //reset cursor to top left square
         else
            state<=nextstate; //update current state to calculated next state
    end
 
    //combinational logic
    //determines the next cursor position based on current state and the buttton pulses
    always @(*) begin //state diagram for the 3x3
        nextstate=state;
        case(state)
            S0: begin 
                if (next_pulse) //move from square 0 to square 1 
                    nextstate = S1; 
                else if (prev_pulse) //move from square 0 to square 8
                    nextstate=S8;
                end
            S1: begin
                if (next_pulse) //move from square 1 to square 2
                    nextstate = S2;
                else if (prev_pulse) //move from square 1 to square 0
                    nextstate = S0;
                end
            S2: begin
                if (next_pulse) //moves from square 2 to square 3
                    nextstate = S3;
                else if (prev_pulse) //moves from square 2 to square 1
                    nextstate = S1;
                end
            S3: begin
                if (next_pulse) //moves from square 3 to square 4
                    nextstate = S4;
                else if (prev_pulse) //moves from square 3 to square 2
                    nextstate = S2;
            end
            S4: begin
                if (next_pulse) //moves from square 4 to square 5
                    nextstate = S5;
                else if (prev_pulse) //moves from square 4 to square 3
                    nextstate = S3;
            end
            S5: begin
                if (next_pulse) //moves from square 5 to square 6
                    nextstate = S6;
                else if (prev_pulse) //moves from square 5 to square 4
                    nextstate = S4;
            end
            S6: begin
                if (next_pulse) //moves from square 6 to square 7
                    nextstate = S7;
                else if (prev_pulse) //moves from square 6 to square 5
                    nextstate = S5;
            end
            S7: begin
                if (next_pulse) //moves from square 7 to square 8
                    nextstate = S8;
                else if (prev_pulse) //moves from square 7 to square 6
                    nextstate = S6;
            end
            S8: begin
                if (next_pulse) //moves from square 8 to square 0
                    nextstate = S0; 
                else if (prev_pulse) //moves from square 8 to square 7
                    nextstate = S7; 
            end
            default: nextstate = S0; //default state to square 0
        endcase
    end
    
    //assigns value to cursorp for each state
    always @(*) begin
        cursorp = 4'd0; //default cursorp
        case (state)
            S0: cursorp = 4'd0;
            S1: cursorp = 4'd1;
            S2: cursorp = 4'd2;
            S3: cursorp = 4'd3;
            S4: cursorp = 4'd4;
            S5: cursorp = 4'd5;
            S6: cursorp = 4'd6;
            S7: cursorp = 4'd7;
            S8: cursorp = 4'd8;
            default: cursorp = 4'd0;
        endcase
    end
            
    
endmodule
