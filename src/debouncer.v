`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2023 06:07:21 PM
// Design Name: 
// Module Name: debouncer
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: This module simulates debounce of an incoming push button signal with the result only a single 
//              1 clock wide output. The output locks out for 10 ms so a maximum of one pulse per 10 ms.
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module debouncer(
    input clk,
    input reset,
    input pb_in, // input from push button
    output pb_pulse, // output pulse (1 clock wide)
    output [31:0] count);
        
    wire pulse;
    wire rising_edge;
    wire q0, q1, q2;
    
    // look for a rising edge 
    dff U2(.clk(clk), .reset(reset), .d(pb_in), .q(q0)); // d flip flop
    dff U3(.clk(clk), .reset(reset), .d(q0), .q(q1)); //d flip flop
    assign rising_edge = q0 & (~q1); //interprets a rising edge

    counter_enable U1(
    .en(1'b1),
    .clk(clk),
    .reset(reset),
    .clear(rising_edge), //cleares the counter when there is a rising edge
    .pulse(pb_pulse), //sends out a pulse at the second to last count 
    .cnt(count)
    );
                             
endmodule