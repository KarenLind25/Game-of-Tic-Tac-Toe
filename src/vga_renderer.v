`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 03:33:19 PM
// Design Name: 
// Module Name: vga_renderer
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


module vga_renderer(
    input wire [9:0] hpos,
    input wire [9:0] vpos,
    input wire display_on,
    input [17:0] board_state, //stores the values of the 9 squares
    input [3:0] cursorp, //stores the value of the current cursor position
    
    output reg [3:0]red, //red color signal
    output reg [3:0]green, //green color signal
    output reg [3:0]blue //blue color signal
    );
    
    wire x_wins; //high when x has won
    wire o_wins; //high when o has won
    wire draw; //high when the board is full
    
    //checks the current board state to detirmine if x has won, o has won or if the game has ended in a draw
    game_checker checkgame(.board_state(board_state),.x_wins(x_wins),.o_wins(o_wins),.draw(draw));//need this to display x_wins, o_wins and draw
    
    //wires that carry the color values for all possible x's
    wire [35:0] x_red;
    wire [35:0] x_green;
    wire [35:0] x_blue;
    
    //instantiate 9 x display modules, one for each square on the TicTacToe board
    //the horizontal and vertical offsets position the x to the corrosponding square
    //each instance outputs it color values to a seperate section of the x_red, x_green and x_blue buses.
    x_display xsquare0 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd0),.red(x_red[3:0]),.green(x_green[3:0]),.blue(x_blue[3:0]));
    x_display xsquare1 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd90),.red(x_red[7:4]),.green(x_green[7:4]),.blue(x_blue[7:4]));
    x_display xsquare2 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd180),.red(x_red[11:8]),.green(x_green[11:8]),.blue(x_blue[11:8]));
    x_display xsquare3 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd0),.red(x_red[15:12]),.green(x_green[15:12]),.blue(x_blue[15:12]));
    x_display xsquare4 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd90),.red(x_red[19:16]),.green(x_green[19:16]),.blue(x_blue[19:16]));
    x_display xsquare5 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd180),.red(x_red[23:20]),.green(x_green[23:20]),.blue(x_blue[23:20]));
    x_display xsquare6 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd0),.red(x_red[27:24]),.green(x_green[27:24]),.blue(x_blue[27:24]));
    x_display xsquare7 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd90),.red(x_red[31:28]),.green(x_green[31:28]),.blue(x_blue[31:28]));
    x_display xsquare8 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd180),.red(x_red[35:32]),.green(x_green[35:32]),.blue(x_blue[35:32]));
    
    //wires that carry the color values for all possible x's
    wire [35:0] o_red;
    wire [35:0] o_green;
    wire [35:0] o_blue;
    
    //instantiate 9 o display modules, one for each square on the TicTacToe board
    //the horizontal and vertical offsets position the o to the corrosponding square
    //each instance outputs it color values to a seperate section of the o_red, o_green and o_blue buses.
    o_display osquare (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd0),.red(o_red[3:0]),.green(o_green[3:0]),.blue(o_blue[3:0]));
    o_display osquare1 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd90),.red(o_red[7:4]),.green(o_green[7:4]),.blue(o_blue[7:4]));
    o_display osquare2 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd0),.h_offset(8'd180),.red(o_red[11:8]),.green(o_green[11:8]),.blue(o_blue[11:8]));
    o_display osquare3 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd0),.red(o_red[15:12]),.green(o_green[15:12]),.blue(o_blue[15:12]));
    o_display osquare4 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd90),.red(o_red[19:16]),.green(o_green[19:16]),.blue(o_blue[19:16]));
    o_display osquare5 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd90),.h_offset(8'd180),.red(o_red[23:20]),.green(o_green[23:20]),.blue(o_blue[23:20]));
    o_display osquare6 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd0),.red(o_red[27:24]),.green(o_green[27:24]),.blue(o_blue[27:24]));
    o_display osquare7 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd90),.red(o_red[31:28]),.green(o_green[31:28]),.blue(o_blue[31:28]));
    o_display osquare8 (.hpos(hpos),.vpos(vpos),.display_on(display_on),.v_offset(8'd180),.h_offset(8'd180),.red(o_red[35:32]),.green(o_green[35:32]),.blue(o_blue[35:32]));
    
    
    always @(*) begin
        red = 4'b0000;
        green = 4'b0000;
        blue = 4'b0000;
        
        if(display_on) begin
            
            //highlight in blue the square selected
            if ((cursorp == 4'd0 && hpos >= 187 && hpos < 273 && vpos >= 105 && vpos < 193)|| //highlight square zero if the cursor is on square zero
                (cursorp == 4'd1 && hpos >= 277 && hpos < 363 && vpos >= 105 && vpos < 193)|| //highlight square one 
                (cursorp == 4'd2 && hpos >= 367 && hpos < 455 && vpos >= 105 && vpos < 193)|| //highlight square two
                (cursorp == 4'd3 && hpos >= 187 && hpos < 273 && vpos >= 197 && vpos < 283)|| //highlight square three
                (cursorp == 4'd4 && hpos >= 277 && hpos < 363 && vpos >= 197 && vpos < 283)|| //highlight square four
                (cursorp == 4'd5 && hpos >= 367 && hpos < 455 && vpos >= 197 && vpos < 283)|| //highlight square five
                (cursorp == 4'd6 && hpos >= 187 && hpos < 273 && vpos >= 287 && vpos < 375)|| //highlight square six
                (cursorp == 4'd7 && hpos >= 277 && hpos < 363 && vpos >= 287 && vpos < 375)|| //highlight square seven
                (cursorp == 4'd8 && hpos >= 367 && hpos < 455 && vpos >= 287 && vpos < 375)) begin //highlight square eight
                
                red   = 4'b0000;
                green = 4'b0000;
                blue  = 4'b1111;
                
            end
            
            
            
            
            //game logic renderer
            //checks if the value of each square is an x or an o 
            //checks whether the x or o display module is generating a pixel 
            //assigns each square the appropriate red green and blue color values to the VGA output
            
            //x's
            
            //square 0
            if (board_state[1:0] == 2'b01 &&  //checks whether the value of square 0 represents an x
                //check whether the x display module is generating a visible pixel
               (x_red[3:0] != 0 || 
                x_green[3:0] != 0||
                x_blue[3:0] !=0)) begin
                
                //Assign the x display's red, green and blue color values to the VGA output
                red   = x_red[3:0];
                green = x_green[3:0];
                blue  = x_blue[3:0];
            
            end
            // Square 1
            if (board_state[3:2] == 2'b01 && 
               (x_red[7:4] != 0 ||
                x_green[7:4] != 0||
                x_blue[7:4] !=0)) begin

                red = x_red[7:4];
                green = x_green[7:4];
                blue = x_blue[7:4];
            end
            
            // Square 2
            if (board_state[5:4] == 2'b01 &&
               (x_red[11:8] != 0 ||
                x_green[11:8] != 0||
                x_blue[11:8] !=0)) begin
                
                red = x_red[11:8];
                green = x_green[11:8];
                blue = x_blue[11:8];
            end
            
            // Square 3
            if (board_state[7:6] == 2'b01 &&
               (x_red[15:12] != 0 ||
                x_green[15:12] != 0||
                x_blue[15:12] !=0)) begin
                
                red = x_red[15:12];
                green = x_green[15:12];
                blue = x_blue[15:12];
            end
            
            // Square 4
            if (board_state[9:8] == 2'b01 &&
               (x_red[19:16] != 0 ||
                x_green[19:16] != 0||
                x_blue[19:16] !=0)) begin
                
                red = x_red[19:16];
                green = x_green[19:16];
                blue = x_blue[19:16];
            end
            
            // Square 5
            if (board_state[11:10] == 2'b01 &&
               (x_red[23:20] != 0 ||
                x_green[23:20] != 0||
                x_blue[23:20] !=0)) begin
                
                red = x_red[23:20];
                green = x_green[23:20];
                blue = x_blue[23:20];
            end
            
            // Square 6
            if (board_state[13:12] == 2'b01 &&
               (x_red[27:24] != 0 ||
                x_green[27:24] != 0||
                x_blue[27:24] !=0)) begin
                
                red = x_red[27:24];
                green = x_green[27:24];
                blue = x_blue[27:24];
            end
            
            // Square 7
            if (board_state[15:14] == 2'b01 &&
               (x_red[31:28] != 0 ||
                x_green[31:28] != 0||
                x_blue[31:28] !=0)) begin
                
                red = x_red[31:28];
                green = x_green[31:28];
                blue = x_blue[31:28];
            end
            
            // Square 8
            if (board_state[17:16] == 2'b01 &&
               (x_red[35:32] != 0 ||
                x_green[35:32] != 0||
                x_blue[35:32] !=0)) begin
                
                red = x_red[35:32];
                green = x_green[35:32];
                blue = x_blue[35:32];
            end
            

            /////////////////
            //o's
            
            // Square 0
            if (board_state[1:0] == 2'b10 && 
               (o_red[3:0] != 0 ||
                o_green[3:0] != 0||
                o_blue[3:0] !=0)) begin
                
                red   = o_red[3:0];
                green = o_green[3:0];
                blue  = o_blue[3:0];
            
            end
            // Square 1
            if (board_state[3:2] == 2'b10 &&
               (o_red[7:4] != 0 ||
                o_green[7:4] != 0||
                o_blue[7:4] !=0)) begin

                red = o_red[7:4];
                green = o_green[7:4];
                blue = o_blue[7:4];
            end
            
            // Square 2
            if (board_state[5:4] == 2'b10 &&
               (o_red[11:8] != 0 ||
                o_green[11:8] != 0||
                o_blue[11:8] !=0)) begin
                
                red = o_red[11:8];
                green = o_green[11:8];
                blue = o_blue[11:8];
            end
            
            // Square 3
            if (board_state[7:6] == 2'b10 &&
               (o_red[15:12] != 0 ||
                o_green[15:12] != 0||
                o_blue[15:12] !=0)) begin
                
                red = o_red[15:12];
                green = o_green[15:12];
                blue = o_blue[15:12];
            end
            
            // Square 4
            if (board_state[9:8] == 2'b10 &&
               (o_red[19:16] != 0 ||
                o_green[19:16] != 0||
                o_blue[19:16] !=0)) begin
                
                red = o_red[19:16];
                green = o_green[19:16];
                blue = o_blue[19:16];
            end
            
            // Square 5
            if (board_state[11:10] == 2'b10 &&
               (o_red[23:20] != 0 ||
                o_green[23:20] != 0||
                o_blue[23:20] !=0)) begin
                
                red = o_red[23:20];
                green = o_green[23:20];
                blue = o_blue[23:20];
            end
            
            // Square 6
            if (board_state[13:12] == 2'b10 &&
               (o_red[27:24] != 0 ||
                o_green[27:24] != 0||
                o_blue[27:24] !=0)) begin
                
                red = o_red[27:24];
                green = o_green[27:24];
                blue = o_blue[27:24];
            end
            
            // Square 7
            if (board_state[15:14] == 2'b10 &&
               (o_red[31:28] != 0 ||
                o_green[31:28] != 0||
                o_blue[31:28] !=0)) begin
                
                red = o_red[31:28];
                green = o_green[31:28];
                blue = o_blue[31:28];
            end
            
            // Square 8
            if (board_state[17:16] == 2'b10 &&
               (o_red[35:32] != 0 ||
                o_green[35:32] != 0||
                o_blue[35:32] !=0)) begin
                
                red = o_red[35:32];
                green = o_green[35:32];
                blue = o_blue[35:32];
            end
            
            
            
            
            //GRID
            //vertical lines of the grid
            if ((hpos >= 273 && hpos < 277 && vpos >=105 && vpos < 375) || //left grid line, 105 to 375 pixels high and 273 to 277 pixels wide
                (hpos >= 363 && hpos < 367 && vpos >=105 && vpos < 375)) begin //right grid line, 105 to 375 pixels high and 363 to 367 pixels wide
        
                red   = 4'b1111;
                green = 4'b1111;
                blue  = 4'b1111;
        
            end
            //horizontal lines of the grid
            if ((vpos >= 193 && vpos < 197 && hpos >= 185 && hpos < 455) || //193 to 197 pixels high and 185 to 455 pixels wide             
                (vpos >= 283 && vpos < 287 && hpos >= 185 && hpos < 455)) begin //283 to 287 pixels wide and 185 to 455 pixels wide
            
                red   = 4'b1111;
                green = 4'b1111;
                blue  = 4'b1111;
            end
            //Start of initials
            //rows for K and S
            //1st row 20-23
            //2nd row 24-27
            //3rd row 28-31
            //4th row 32-35
            //5th row 36-39
            
            //K columns 
            //4x4 VGA pixels
            //1st column 20-23 pixels high
            //2nd column 24-27 pixels high
            //3rd column 28-31 pixels high
            //4th column 32-35 pixels high
            //5th column 36-39 pixels high
            
            //top row of K
                //top left corner
            if ((hpos >= 20 && hpos < 24 && 
                 vpos >= 20 && vpos < 24)|| 
                 
                 //top right corner
                 (hpos >=36 && hpos < 40 &&
                 vpos >= 20 && vpos < 24)) begin
                 
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                 
            end
            //second row of K
                //far left pixel
            if ((hpos >= 20 && hpos < 24 &&
                 vpos >= 24 && vpos < 28)||
                //pixel second from right              
                (hpos >= 32 && hpos < 36 &&
                 vpos >= 24 && vpos < 28)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                              
            end
            //third row of K 
                //far left pixel
            if ((hpos >= 20 && hpos < 24 &&
                 vpos >= 28 && vpos < 32)||
                 
                //middle pixel           
                (hpos >= 28 && hpos < 32 &&
                 vpos >= 28 && vpos < 32)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
            end 
            //fourth row of K                  
                //far left pixel
            if ((hpos >= 20 && hpos < 24 &&
                 vpos >= 32 && vpos < 36)||
                
                //pixel second from the right              
                (hpos >= 32 && hpos < 36 &&
                 vpos >= 32 && vpos < 36)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                              
            end              
            //fifth row of K
                //far left pixel
            if ((hpos >= 20 && hpos < 24 &&
                 vpos >= 36 && vpos < 40)||
                
                //far right pixel              
                (hpos >= 36 && hpos < 40 &&
                 vpos >= 36 && vpos < 40)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                         
            end
            //K columns 
            //4x4 VGA pixels
            //1st column 20-23
            //2nd column 24-27
            //3rd column 28-31
            //4th column 32-35
            //5th column 36-39
            
            //first row of S
                //3 pixels from the right
             if ((hpos >= 47  && hpos < 59  &&
                  vpos >= 20 && vpos < 24)) begin
                 
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                 
            end
            //second row of S
                //far left pixel
            if ((hpos >= 43 && hpos < 47 &&
                 vpos >= 24 && vpos < 28)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                              
            end
            //third row of S
                //middle two pixels
            if ((hpos >= 47 && hpos < 55 &&
                 vpos >= 28 && vpos < 32)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                 
             end
            //fourth row of S
                //far right pixel
            if ((hpos >= 55 && hpos < 59 &&
                 vpos >= 32 && vpos < 36)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;
                              
            end              
            //fifth row of S
                //three far left pixels
            if ((hpos >= 43 && hpos < 55 &&
                 vpos >= 36 && vpos < 40)) begin
                              
                 red   = 4'b1111;
                 green = 4'b1111;
                 blue  = 4'b1111;             
            end   
            
            //display x wins or o wins 
            if(x_wins || o_wins) begin
                //the word wins will be displayed no matter what
                //WINS
                // Letter W
                if (hpos >= 270 && hpos < 310 &&
                    vpos >= 400 && vpos < 440 &&
                    (
                        //vertical line to the far left
                        (hpos >= 270 && hpos < 275)
                
                        ||
                
                        //vertical line to the far right
                        (hpos >= 305 && hpos <310)
                
                    )||
                    //diagonal from left corner to middle
                    (hpos >= 270 && hpos < 290 && vpos >= 420 && vpos < 440 &&
                    ((hpos - 270) + (vpos - 400) >= 36 &&
                    (hpos - 270) + (vpos - 400) <= 42))
                    
                    ||
                    //diagonal from right corner to middle               
                    (hpos >= 290 && hpos < 310 && vpos >= 420 && vpos < 440 &&
                    ((hpos - 270 >= vpos - 400 - 3) &&
                    (hpos - 270 <= vpos - 400 + 3)))
                    ) begin
                
                    red   = 4'b1111;
                    green = 4'b1111;
                    blue  = 4'b1111;
                end
                // Letter I
                if (
                    //horizontal top line of the I
                   (hpos >= 315 && hpos < 335 &&
                    vpos >= 400 && vpos < 406) ||
                    
                    //vertical part of the I
                   (hpos >= 322 && hpos < 328 &&
                    vpos >= 406 && vpos < 434) ||
                    
                    //horizontal bottom line of the I
                   (hpos >= 315 && hpos < 335 &&
                    vpos >= 434 && vpos < 440)
                    ) begin
                    
                    red   = 4'b1111;
                    green = 4'b1111;
                    blue  = 4'b1111;
                end
                // Letter N
                if (
                    //left vertical line of the N
                    (hpos >= 340 && hpos < 346 &&
                     vpos >= 400 && vpos < 440) ||
                    
                    //right vertical of the N
                    (hpos >= 374 && hpos < 380 &&
                     vpos >= 400 && vpos < 440) ||
                    
                    //diagonal from top left corner
                    (hpos >= 340 && hpos < 380 &&
                     vpos >= 400 && vpos < 440 &&
                    (hpos - 340 >= vpos - 400 - 3) &&
                    (hpos - 340 <= vpos - 400 + 3))
                    ) begin
                    
                    red   = 4'b1111;
                    green = 4'b1111;
                    blue  = 4'b1111;
                end
                
                // Letter S
                if (
                    //top horizontal line of the S
                    (hpos >= 385 && hpos < 425 &&
                    vpos >= 400 && vpos < 406) ||
                    
                    //far left vertical line of the S
                    (hpos >= 385 && hpos < 391 &&
                    vpos >= 400 && vpos < 420) ||

                    //middle horizontal line of the S
                    (hpos >= 385 && hpos < 425 &&
                    vpos >= 417 && vpos < 423) ||
                    
                    //far right vertical line of the S
                    (hpos >= 419 && hpos < 425 &&
                    vpos >= 420 && vpos < 440) ||

                    //bottom horizontal line of the S
                    (hpos >= 385 && hpos < 425 &&
                    vpos >= 434 && vpos < 440)
                    ) begin
                    
                    red   = 4'b1111;
                    green = 4'b1111;
                    blue  = 4'b1111;
                end
                
                //display x when x wins
                if (x_wins &&
                    hpos >= 220 && hpos < 260 &&
                    vpos >= 400 && vpos < 440 &&
                    (
                        // Top left to bottom right
                        ((hpos - 220) >= (vpos - 400) - 3 &&
                         (hpos - 220) <= (vpos - 400) + 3)
                
                        ||
                
                        // Top right to bottom left
                        ((hpos - 220) + (vpos - 400) >= 36 &&
                         (hpos - 220) + (vpos - 400) <= 42)
                    ))begin
                    
                    red   = 4'b0000;
                    green = 4'b1111;
                    blue  = 4'b1111;
                end
                
                //display o when o wins
                if (o_wins &&
                    (
                    //top horizontal line of the o
                    (hpos >= 220 && hpos < 260 &&
                     vpos >= 400 && vpos < 406) ||
                    
                    //bottom horizontal line of the o
                    (hpos >= 220 && hpos < 260 &&
                     vpos >= 434 && vpos < 440) ||
                    
                    //far left vertical line of the o
                    (hpos >= 220 && hpos < 226 &&
                     vpos >= 400 && vpos < 440) ||
                    
                    //far right vertical line of the o
                    (hpos >= 254 && hpos < 260 &&
                     vpos >= 400 && vpos < 440)
                    )) begin
                    red   = 4'b1111;
                    green = 4'b0000;
                    blue  = 4'b1111;
                end                   
            end
        end
    end
    
    
endmodule
