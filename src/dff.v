`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2023 08:10:54 PM
// Design Name: 
// Module Name: dff_en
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

module dff(
    input clk,
    input reset,
    input d,
    output reg q
    );
    
    always @(posedge clk or posedge reset) begin
        if (reset==1) q<=1'b0;//reset q to 0
        else q<=d;//q takes the value of d at the rising edge of the clock
    end
    
endmodule
