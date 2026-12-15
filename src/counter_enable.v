`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/28/2023 01:35:37 PM
// Design Name: 
// Module Name: le9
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

module counter_enable(
    input en,
    input clk,
    input reset,
    input clear,
    output pulse,
    output reg [31:0] cnt
    );

parameter terminal_count = 32'd1000000; // This sets the time between successive button pushes. Lock out for at least 10 ms.
                                   // 10 ms = 10e-3. 100 MHz = 100 million clocks per second * 10e-3 = 1000000 
reg [31:0] next_cnt;

// flip-flops (state memeory)
always @(posedge clk or posedge reset) begin
    if (reset==1'b1) cnt<=terminal_count; // reset to zero 
    else cnt <= next_cnt;
end

// next-state logic 
always @(*) begin
    if(en) begin // check for the enable 
        if (cnt == terminal_count) begin
            if (clear==1) next_cnt = 0; // if the counter reaches terminal count and is cleared 
            else next_cnt = cnt; //next_cnt stays at the value of cnt until terminal cnt is cleared
        end
        else next_cnt = cnt + 1; // new concept -- a counter! 
    end 
    else next_cnt = cnt; // if enable is low stay in the same state 
end

// output logic 
assign pulse = (cnt == (terminal_count-1)); // at the 2nd to last state send out a pulse... not last state otherwise reset would cause a pulse

endmodule
