`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.09.2026 19:50:37
// Design Name: 
// Module Name: approx_multiplier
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


module approx_multiplier(
    input  [7:0] a,
    input  [7:0] b,
    output [15:0] product
);

wire [15:0] exact_product;

assign exact_product = a * b;

/* Approximation:
   Force lowest 4 bits to zero
*/

assign product = {exact_product[15:4],4'b0000};

endmodule
