`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:22:50
// Design Name: 
// Module Name: timer_counter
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


module timer_counter (
    input wire clk,
    input wire reset,
    output reg pulse_1s,
    output reg pulse_2s,
    output reg slow_clk
);
    parameter integer CLK_FREQ = 50_000_000;
    reg [31:0] count_1s;
    reg [31:0] count_2s;
    reg [31:0] blink_count;
    always @(posedge clk) begin
        if (reset) begin
            count_1s <= 0;
            count_2s <= 0;
            blink_count <= 0;
            pulse_1s <= 0;
            pulse_2s <= 0;
            slow_clk <= 0;
        end else begin
            if (count_1s >= CLK_FREQ - 1) begin
                count_1s <= 0;
                pulse_1s <= 1;
            end else begin
                count_1s <= count_1s + 1;
                pulse_1s <= 0;
            end
            if (count_2s >= (2*CLK_FREQ) - 1) begin
                count_2s <= 0;
                pulse_2s <= 1;
            end else begin
                count_2s <= count_2s + 1;
                pulse_2s <= 0;
            end
            if (blink_count >= (CLK_FREQ/2) - 1) begin
                blink_count <= 0;
                slow_clk <= ~slow_clk;
            end else begin
                blink_count <= blink_count + 1;
            end
        end
    end
endmodule
