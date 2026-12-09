`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:13:59
// Design Name: 
// Module Name: config_registers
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


module config_registers (
    input wire clk,
    input wire reset,
    input wire write_enable,
    input wire [7:0] temp_threshold_in,
    input wire [7:0] light_threshold_in,
    output reg [7:0] temp_threshold,
    output reg [7:0] light_threshold
);
    always @(posedge clk) begin
        if (reset) begin
            temp_threshold <= 0;
            light_threshold <= 0;
        end else if (write_enable) begin
            temp_threshold <= temp_threshold_in;
            light_threshold <= light_threshold_in;
        end
    end
endmodule

