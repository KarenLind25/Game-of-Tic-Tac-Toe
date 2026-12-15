`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/11/2026 05:33:51 PM
// Design Name: 
// Module Name: o_display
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


module o_display(
    input wire [9:0] hpos, //current horizontal pixel coordinate
    input wire [9:0] vpos, //current horizontal pixel coordinate
    input wire display_on, //indicates whether the pixel is within the visible display area
    input [7:0]v_offset,//need to be able to add 180 to fit every square
    input [7:0]h_offset,//need to be able to add 180 to fit every square
    
    output reg [3:0]red, //red color signal for current pixel
    output reg [3:0]green, //green color signal for current pixel
    output reg [3:0]blue //blue color signal for the current pixel
    );
    
    always @(*) begin 
        red   = 4'b0000;
        green = 4'b0000;
        blue  = 4'b0000;
        
        if (display_on)begin
            //top row of o
            if (vpos >= 107 + v_offset && vpos < 116 + v_offset && //only 9 pixels high
                hpos >= 215 + h_offset && hpos < 245 + h_offset) begin //30 pixels in a row
                 
                red   = 4'b1111;
                green = 4'b0000;
                blue  = 4'b1111;
            end
            //second row of o
            if (vpos >= 116 + v_offset && vpos < 125 + v_offset && //only 9 pixels high
                hpos >= 205 + h_offset && hpos < 215 + h_offset ||
               
                vpos >= 116 + v_offset && vpos < 125 + v_offset && 
                hpos >= 245 + h_offset && hpos < 255 + h_offset) begin
               
                red   = 4'b1111;
                green = 4'b0000;
                blue  = 4'b1111;
            end
           //third row of o
            if (vpos >= 125 + v_offset && vpos < 135 + v_offset && //now we have 10 pixels
                hpos >= 196 + h_offset && hpos < 205 + h_offset ||//only 9 pixels wide
              
                vpos >= 125 + v_offset && vpos < 135 + v_offset && 
                hpos >= 255 + h_offset && hpos < 264 + h_offset) begin
              
                red   = 4'b1111;
                green = 4'b0000;
                blue  = 4'b1111;
            end
            //rows 4-6 of o
            if (vpos >= 135 + v_offset && vpos < 165 + v_offset && //now we have 10 pixels again but we will go down 3 rows at a time
                hpos >= 187 + h_offset && hpos < 196 + h_offset ||//only 9 pixels wide
              
                vpos >= 135 + v_offset && vpos < 165 + v_offset && 
                hpos >= 264 + h_offset && hpos < 273 + h_offset) begin
              
                red   = 4'b1111;
                green = 4'b0000;
                blue  = 4'b1111;
           end
           //seventh row of o
           if (vpos >= 165 + v_offset && vpos < 175 + v_offset && //now we have 10 pixels
               hpos >= 196 + h_offset && hpos < 205 + h_offset ||//only 9 pixels wide
              
               vpos >= 165 + v_offset && vpos < 175 + v_offset && 
               hpos >= 255 + h_offset && hpos < 264 + h_offset) begin
              
               red   = 4'b1111;
               green = 4'b0000;
               blue  = 4'b1111;
           end
           //eigth row of o
           if (vpos >= 175 + v_offset && vpos < 184 + v_offset && //only 9 pixels high
               hpos >= 205 + h_offset && hpos < 215 + h_offset ||
              
               vpos >= 175 + v_offset && vpos < 184 + v_offset && 
               hpos >= 245 + h_offset && hpos < 255 + h_offset) begin
              
               red   = 4'b1111;
               green = 4'b0000;
               blue  = 4'b1111;
           end
           //last row of o
           if (vpos >= 184 + v_offset && vpos < 193 + v_offset && //only 9 pixels high
               hpos >= 215 + h_offset && hpos < 245 + h_offset) begin//30 pixels in a row
                
               red   = 4'b1111;
               green = 4'b0000;
               blue  = 4'b1111;
           end
        end
    end
             
    
endmodule
