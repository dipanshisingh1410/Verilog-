`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.08.2025 21:59:44
// Design Name: 
// Module Name: full_adder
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


module full_adder(
input [0:3] a, 
input [0:3] b,
output [0:4] c 
); 

wire [1:4] carry; 

assign c[0]=a[0]^ b[0]; 
assign c[1]=a[1]^ b[1]^carry[1];
assign c[2]=a[2]^ b[2]^carry[2];
assign c[3]=a[3]^b[3]^carry[3];  
assign carry[1]= a[0]&b[0]; 
assign carry[2]= (a[1]&b[1])|(carry[1]&(a[1]|b[1])); 
assign carry[3]= (a[2]&b[2])|(carry[2]&(a[2]|b[2])); 
assign carry[4]= (a[3]&b[3])|(carry[3]&(a[3]|b[3]));
assign c[4]=carry[4]; 

endmodule  
