`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 09:13:38 AM
// Design Name: 
// Module Name: button_controller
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


module button_controller(
    input btn_next, //physical push button that moves the cursor to the next square
    input btn_prev, //physical push button that moves the cursor to the previous square 
    input btn_select, //physical push button that selects the square that the cursor is at
    input reset, //resets the game
    input clk, //25MHz
    
    output next, //debounced pulse of btn_next
    output prev, //debounced pulse of btn_prev
    output select //debounced pulse of btn_select
    );
    
    //debounces the physical push button btn_next
    debouncer onext (.clk(clk),.reset(reset),.pb_in(btn_next),.pb_pulse(next),.count());
    
    //debounces the physical push button btn_prev
    debouncer oprev (.clk(clk),.reset(reset),.pb_in(btn_prev),.pb_pulse(prev),.count());
    
    //debounces the physical push button btn_select
    debouncer oselect (.clk(clk),.reset(reset),.pb_in(btn_select),.pb_pulse(select),.count());
    
endmodule
