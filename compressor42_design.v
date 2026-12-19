`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.11.2026 17:05:35
// Design Name: 
// Module Name: compressor42_design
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


`timescale 1ns / 1ps

module compressor42_design (
    input wire X1, X2, X3, X4, Cin,
    output wire Sum, Carry, Cout
);

    wire sum1, carry1;

    fulladder42 FA1 (
        .A(X1),
        .B(X2),
        .Cin(X3),
        .Sum(sum1),
        .Cout(carry1)
    );

    fulladder42 FA2 (
        .A(sum1),
        .B(X4),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    assign Carry = carry1;

endmodule


module fulladder42 (
    input wire A, B, Cin,
    output wire Sum, Cout
);

    assign Sum = A ^ B ^ Cin;
    assign Cout = (A & B) | (Cin & (A ^ B));

endmodule
