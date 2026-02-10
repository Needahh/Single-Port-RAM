`include "ram_1.v"
`timescale 1ns / 1ps

module ram_1_tb;

    // 1. Declare inputs as regs and outputs as wires
    reg clk;
    reg cs;
    reg wr;
    reg rd;
    reg [9:0] addr;
    reg [7:0] data_in; // Temporary reg to drive the inout bus
    wire [7:0] data;

    // 2. Instantiate the Unit Under Test (UUT)
    ram_1 uut (                
        .addr(addr), 
        .data(data), 
        .clk(clk), 
        .rd(rd), 
        .wr(wr), 
        .cs(cs)
    );

    // 3. Drive the inout bus for writing
    assign data = (cs && wr) ? data_in : 8'hZZ;

    // 4. Generate a clock signal
    always #5 clk = ~clk;

    // 5. Stimulus process
    initial begin
        // Initialize Signals
        clk = 0;
        cs = 0;
        wr = 0;
        rd = 0;
        addr = 0;
        data_in = 0;

        // Wait for global reset
        #100;
        
        // --- Test Case 1: Write to Address 5 ---
        @(posedge clk);
        cs = 1;
        wr = 1;
        rd = 0;
        addr = 10'd5;
        data_in = 8'hA5;
        
        // --- Test Case 2: Read from Address 5 ---
        @(posedge clk);
        wr = 0;
        rd = 1;
        addr = 10'd5;
        
        // --- Test Case 3: Read from Address 6 (Should be 0 or high-z) ---
        @(posedge clk);
        addr = 10'd6;

        #20;
        $finish; // End simulation
    end

endmodule