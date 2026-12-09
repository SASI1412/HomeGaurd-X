`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:15:08
// Design Name: 
// Module Name: tb_config_registers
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




module tb_config_registers;
    reg clk;
    reg reset;
    reg write_enable;
    reg [7:0] temp_threshold_in;
    reg [7:0] light_threshold_in;
    wire [7:0] temp_threshold;
    wire [7:0] light_threshold;
    config_registers uut (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .temp_threshold_in(temp_threshold_in),
        .light_threshold_in(light_threshold_in),
        .temp_threshold(temp_threshold),
        .light_threshold(light_threshold)
    );
    always #10 clk = ~clk;
    initial begin
        clk = 0;
        reset = 1;
        write_enable = 0;
        temp_threshold_in = 0;
        light_threshold_in = 0;
        #40 reset = 0;
        #40;
        write_enable = 1;
        temp_threshold_in = 8'd50;
        light_threshold_in = 8'd40;
        #20 write_enable = 0;
        #60;
        write_enable = 1;
        temp_threshold_in = 8'd60;
        light_threshold_in = 8'd30;
        #20 write_enable = 0;
        #100 $finish;
    end
endmodule

