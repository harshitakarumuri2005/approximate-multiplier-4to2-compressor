`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.11.2026 17:08:09
// Design Name: 
// Module Name: compressor42_testbench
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

module compressor42_testbench;

    reg X1, X2, X3, X4, Cin;

    wire Sum, Carry, Cout;

    integer i;
    integer input_total;
    integer output_total;
    integer errors;

    // Instantiate the compressor design
    compressor42_design uut (
        .X1(X1),
        .X2(X2),
        .X3(X3),
        .X4(X4),
        .Cin(Cin),
        .Sum(Sum),
        .Carry(Carry),
        .Cout(Cout)
    );

    initial begin

        $display("Starting 4:2 Compressor Test");

        errors = 0;

        // Test all 32 input combinations
        for (i = 0; i < 32; i = i + 1) begin

            {X1, X2, X3, X4, Cin} = i;

            #10;

            // Calculate input sum
            input_total = X1 + X2 + X3 + X4 + Cin;

            // Calculate output sum
            output_total = Sum + (2 * Carry) + (2 * Cout);

            // Compare input and output
            if (input_total != output_total) begin

                $display("ERROR: Input=%b%b%b%b%b",
                         X1, X2, X3, X4, Cin);

                $display("Input=%0d Output=%0d",
                         input_total, output_total);

                errors = errors + 1;

            end

        end

        // Display final result
        if (errors == 0)
            $display("PASS: All 32 test cases passed!");

        else
            $display("FAIL: %0d test cases failed", errors);

        $display("Test Completed");

        $finish;

    end

endmodule

