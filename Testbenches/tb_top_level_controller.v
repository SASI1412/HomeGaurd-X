`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:34:00
// Design Name: 
// Module Name: tb_top_level_controller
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

module tb_top_level_controller;
    reg clk;
    reg reset;
    reg [7:0] temp_value;
    reg [7:0] light_level;
    reg motion_detected;
    reg write_enable;
    reg [7:0] temp_threshold_in;
    reg [7:0] light_threshold_in;
    wire fan_on;
    wire room_light;
    wire buzzer_on;
    wire security_leds;
    top_level_controller uut (
        .clk(clk),
        .reset(reset),
        .temp_value(temp_value),
        .light_level(light_level),
        .motion_detected(motion_detected),
        .write_enable(write_enable),
        .temp_threshold_in(temp_threshold_in),
        .light_threshold_in(light_threshold_in),
        .fan_on(fan_on),
        .room_light(room_light),
        .buzzer_on(buzzer_on),
        .security_leds(security_leds)
    );
    always #10 clk = ~clk;
    initial begin
        clk = 0;
        reset = 1;
        write_enable = 0;
        temp_value = 0;
        light_level = 0;
        motion_detected = 0;
        temp_threshold_in = 0;
        light_threshold_in = 0;
        #50 reset = 0;
        write_enable = 1;
        temp_threshold_in = 8'd50;
        light_threshold_in = 8'd40;
        #20 write_enable = 0;
        #50 temp_value = 60;
        #50 light_level = 20;
        #100 motion_detected = 1;
        #200 motion_detected = 0;
        #200 $finish;
    end
endmodule
