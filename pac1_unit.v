`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.11.2026 18:08:08
// Design Name: 
// Module Name: pac1_unit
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


module pac1_unit (
    input  wire x1,
    input  wire x2,
    input  wire x3,
    input  wire x4,

    output wire sum,
    output wire carry
);

    assign sum = x1 | x2 | x3;
    assign carry = x4;

endmodule

