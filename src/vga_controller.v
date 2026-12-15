`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:32:58 PM
// Design Name: 
// Module Name: vga_controller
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


module vga_controller(
    input clk, //the main clk from the basys board
    input reset, //resets the pixel to 0
    input pixel_tick, //tells the controller when to move to the next pixel
    
    output reg [9:0]hpos, //current horizontal pixel location
    output reg [9:0]vpos, //current vertical pixel location
    
    output hsync,//horizontal synchronization signal
    output vsync,//vertical synchronization signal
    output display_on //indicates wether the current pixel is within the visible area
    );
    
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin //asynchronous reset
            hpos <= 0;
            vpos <= 0;
        end
        else if (pixel_tick) begin //pixel_tick is a divided clock that moves at 25MHz 
            if (hpos == 799) begin //when the the horizontal pos reaches pixel 800 it resets to pixel 0
                hpos <= 0;
                //nested inside because it only changes once a whole horizontal line finishes
                if (vpos == 524)//when the vertical position reaches pixel 525 vertically it resets to pixel 0
                    vpos <= 0;
                else
                    vpos <= vpos + 1; //moves one line every time a horizontal one finishes
                end
            else begin
                hpos <= hpos + 1;//moves every rising edge of the clock
            end    
        end
    end
    
    assign hsync = ~((hpos >= 656) && (hpos < 752)); //generates the horizontal synchronization signal, new horizontal line is beginning
   
       // Active-low vertical synchronization
    assign vsync = ~((vpos >= 490) && (vpos < 492)); //generates the horizontal synchronization signal, new frame is beginning
   
       // Visible screen area
    assign display_on = (hpos < 640) && (vpos < 480);

endmodule
