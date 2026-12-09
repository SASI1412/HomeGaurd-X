`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.01.2026 12:58:07
// Design Name: 
// Module Name: tb_temp_fan_controller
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


module tb_temp_fan_controller;

    reg clk;
    reg reset;
    reg [7:0] temp_value;
    reg [7:0] temp_threshold;

    wire fan_on;
    wire overheat_alarm;

    temp_fan_controller #(
    .CLK_FREQ(10),
    .ALARM_TIME(2)
) uut (
    .clk(clk),
    .reset(reset),
    .temp_value(temp_value),
    .temp_threshold(temp_threshold),
    .fan_on(fan_on),
    .overheat_alarm(overheat_alarm)
);


    always #10 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        temp_value = 0;
        temp_threshold = 50;

        #50 reset = 0;

        #50 temp_value = 30;
        #200 temp_value = 60;

        #200000000;
        temp_value = 40;

        #100 $finish;
    end

endmodule

