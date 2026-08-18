`timescale 1ns/1ps

module digital_stopwatch #(
    parameter CLK_FREQ = 10
)(
    input  wire       clk,
    input  wire       reset,
    input  wire       start_stop,

    output reg [5:0]  seconds,
    output reg [5:0]  minutes
);

    // Clock divider counter
    reg [31:0] clk_count;

    // Stopwatch running status
    reg running;

    // Generate one-second enable pulse
    wire one_second;

    assign one_second = (clk_count == CLK_FREQ - 1);

    // Start/Stop control and stopwatch counter
    always @(posedge clk) begin

        if (reset) begin
            clk_count <= 32'd0;
            seconds   <= 6'd0;
            minutes   <= 6'd0;
            running   <= 1'b0;
        end

        else begin

            // Toggle Start/Stop
            if (start_stop)
                running <= ~running;

            // Clock divider
            if (one_second)
                clk_count <= 32'd0;
            else
                clk_count <= clk_count + 32'd1;

            // Stopwatch counting
            if (running && one_second) begin

                if (seconds == 6'd59) begin
                    seconds <= 6'd0;

                    if (minutes == 6'd59)
                        minutes <= 6'd0;
                    else
                        minutes <= minutes + 6'd1;
                end

                else begin
                    seconds <= seconds + 6'd1;
                end

            end

        end

    end

endmodule
