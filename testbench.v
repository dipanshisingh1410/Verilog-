`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 22:03:21
// Design Name: 
// Module Name: testbench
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

module testbench(); 
reg [0:3] a,b;
wire [0:4] c; 

full_adder utt(
.a(a), 
.b(b),
.c(c)
);  

initial begin 
a=4'b0010; b=4'b1101; #10; 
a=4'b1111; b=4'b1000; #10; 
end 
    
endmodule   
  