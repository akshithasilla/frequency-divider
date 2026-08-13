`timescale 1ns/1ps

module frequency_divider_tb;

reg clk;
reg reset;

wire clk_div2;

frequency_divider uut (
    .clk(clk),
    .reset(reset),
    .clk_div2(clk_div2)
);

// 10 ns clock period
always #5 clk = ~clk;

initial begin

    $monitor(
        "Time=%0t | CLK=%b | Reset=%b | Divided_CLK=%b",
        $time,
        clk,
        reset,
        clk_div2
    );

    clk   = 1'b0;
    reset = 1'b1;

    // Reset
    #10;
    reset = 1'b0;

    // Run for several clock cycles
    #100;

    $finish;

end

endmodule