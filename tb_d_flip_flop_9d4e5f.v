// Testbench for D Flip-Flop
`include "d_flip_flop_8a2b3c.v" // Include the D Flip-Flop module

module tb_d_flip_flop;

    // Define testbench signals
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation: 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Toggle clk every 5 time units
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        #10; // Wait for a bit

        // Release reset
        rst_n = 1;
        #10;

        // Apply test vectors
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;

        // Finish simulation
        #10;
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b", $time, rst_n, d, q);
    end

endmodule