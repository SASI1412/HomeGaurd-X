`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:24:13
// Design Name: 
// Module Name: tb_timer_counter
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

module tb_timer_counter;
    reg clk;
    reg reset;
    wire pulse_1s;
    wire pulse_2s;
    wire slow_clk;
    timer_counter #(
        .CLK_FREQ(10)
    ) uut (
        .clk(clk),
        .reset(reset),
        .pulse_1s(pulse_1s),
        .pulse_2s(pulse_2s),
        .slow_clk(slow_clk)
    );
    always #10 clk = ~clk;
    initial begin
        clk = 0;
        reset = 1;
        #40 reset = 0;
        #500 $finish;
    end
endmodule
