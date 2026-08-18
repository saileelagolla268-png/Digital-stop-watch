`timescale 1ns/1ps

module digital_stopwatch_tb;

    reg clk;
    reg reset;
    reg start_stop;

    wire [5:0] seconds;
    wire [5:0] minutes;

    // Instantiate Design Under Test
    digital_stopwatch #(
        .CLK_FREQ(10)
    ) dut (
        .clk(clk),
        .reset(reset),
        .start_stop(start_stop),
        .seconds(seconds),
        .minutes(minutes)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("digital_stopwatch.vcd");
        $dumpvars(0, digital_stopwatch_tb);

        // Initial values
        clk       = 1'b0;
        reset     = 1'b1;
        start_stop = 1'b0;

        $display("==============================================");
        $display("          DIGITAL STOPWATCH TESTBENCH");
        $display("==============================================");
        $display(" Time | RESET | START/STOP | MINUTES | SECONDS");
        $display("----------------------------------------------");

        // Reset
        #20;

        $display(" %4t |   %b   |      %b      |    %02d   |   %02d",
                 $time, reset, start_stop, minutes, seconds);

        // Release reset
        reset = 1'b0;

        // Start stopwatch
        #10;
        start_stop = 1'b1;

        #10;
        start_stop = 1'b0;

        // Let stopwatch run
        #100;

        $display(" %4t |   %b   |      %b      |    %02d   |   %02d",
                 $time, reset, start_stop, minutes, seconds);

        #100;

        $display(" %4t |   %b   |      %b      |    %02d   |   %02d",
                 $time, reset, start_stop, minutes, seconds);

        // Stop stopwatch
        start_stop = 1'b1;

        #10;
        start_stop = 1'b0;

        #50;

        $display(" %4t |   %b   |      %b      |    %02d   |   %02d",
                 $time, reset, start_stop, minutes, seconds);

        // Start again
        start_stop = 1'b1;

        #10;
        start_stop = 1'b0;

        #100;

        $display(" %4t |   %b   |      %b      |    %02d   |   %02d",
                 $time, reset, start_stop, minutes, seconds);

        $display("----------------------------------------------");
        $display("Simulation completed successfully.");

        $finish;

    end

endmodule
