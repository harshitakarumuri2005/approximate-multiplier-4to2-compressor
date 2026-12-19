`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 15:12:23
// Design Name: 
// Module Name: ecl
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


module ecl (
    input  wire X4,
    input  wire X3,
    input  wire X2,
    input  wire X1,
    output wire ECL_out
);

    assign ECL_out = (X1 | X2) & (X4 ~^ X3);

endmodule
