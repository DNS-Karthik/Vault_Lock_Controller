`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2022 07:54:41
// Design Name: 
// Module Name: sdl_tb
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


module sdl_tb();
 reg own_con, bh, pre, own, m1, m2;
    reg [15:0] prec, ownc;
    reg [6:0] m1c, m2c;
    reg [7:0] ranc;
    reg [1:0] opt;
    
    wire unlock_r, unlock_l, err;
    sdl_verilog sl(own_con, bh, pre, own, m1, m2, opt, unlock_r, unlock_l, prec, ownc, m1c, m2c, ranc, err);
    

    initial begin
        own_con = 1'b1; bh = 1'b1; pre = 1'b1; own = 1'b1; opt = 2'b00;
        ownc = 16'd7471; prec = 16'd9863;
        
        #10 own_con = 1'b1; bh = 1'b1; pre = 1'b1; own = 1'b1; opt = 2'b00;
        ownc = 16'd7471; prec = 16'd9763;
        
        #10 own_con = 1'b1; bh = 1'b1; pre = 1'b0; own = 1'b1; m1 = 1'b1; m2 = 1'b1; opt = 2'b01;
        ownc = 16'd7471; m1c = 7'd74; m2c = 7'd65;
        
        #10 own_con = 1'b1; bh = 1'b0; pre = 1'b1; own = 1'b1; m1 = 1'b1; m2 =1'b1; opt = 2'b10;
        ownc = 16'd7471; prec = 16'd9863; m1c = 7'd74; m2c = 7'd65;
        
        #10 own_con = 1'b1; bh = 1'b0; pre = 1'b1; own = 1'b1; m1 = 1'b0; m2 = 1'b1; opt = 2'b10;
        ownc = 16'd7471; prec = 16'd9863; m2c = 7'd65;
        
        #10 own_con = 1'b1; bh = 1'b0; pre = 1'b1; own = 1'b1; m1 = 1'b0; m2 =1'b1; opt = 2'b10;
        ownc = 16'd7471; prec = 16'd9863; m2c = 7'd85;
        
        #10 own_con = 1'b0; bh = 1'b1; pre = 1'b1; own = 1'b0; m1 = 1'b1; m2 =1'b1; opt = 2'b11;
        prec = 16'd9863; m1c = 7'd74; m2c = 7'd65; ranc = 8'b10101101;
        
        #10 own_con = 1'b0; bh = 1'b1; pre = 1'b1; own = 1'b0; m1 = 1'b1; m2 =1'b1; opt = 2'b11;
        prec = 16'd9863; m1c = 7'd74; m2c = 7'd65; ranc = 8'b10101011;
        
        #10 $finish;
        end
endmodule
