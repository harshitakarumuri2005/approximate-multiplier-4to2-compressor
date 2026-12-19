`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.11.2026 18:09:48
// Design Name: 
// Module Name: pac2_unit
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


module pac2_unit (
    input  wire x1,
    input  wire x2,
    input  wire x3,
    input  wire x4,

    output wire sum,
    output wire carry
);

    assign sum = x1 & x2;
    assign carry = x3 | x4;

endmodule

