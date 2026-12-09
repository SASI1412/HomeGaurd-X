`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:32:53
// Design Name: 
// Module Name: top_level_controller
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


module top_level_controller (
    input wire clk,
    input wire reset,
    input wire [7:0] temp_value,
    input wire [7:0] light_level,
    input wire motion_detected,
    input wire write_enable,
    input wire [7:0] temp_threshold_in,
    input wire [7:0] light_threshold_in,
    output wire fan_on,
    output wire room_light,
    output wire buzzer_on,
    output wire security_leds
);
    wire [7:0] temp_threshold;
    wire [7:0] light_threshold;
    config_registers cfg (
        .clk(clk),
        .reset(reset),
        .write_enable(write_enable),
        .temp_threshold_in(temp_threshold_in),
        .light_threshold_in(light_threshold_in),
        .temp_threshold(temp_threshold),
        .light_threshold(light_threshold)
    );
    temp_fan_controller fan_ctrl (
        .clk(clk),
        .reset(reset),
        .temp_value(temp_value),
        .temp_threshold(temp_threshold),
        .fan_on(fan_on),
        .overheat_alarm()
    );
    light_controller light_ctrl (
    .clk(clk),
    .reset(reset),
    .light_level(light_level),
    .light_threshold(light_threshold),
    .room_lights(room_light)
);

    intruder_alert_controller alert_ctrl (
        .clk(clk),
        .reset(reset),
        .motion_detected(motion_detected),
        .buzzer_on(buzzer_on),
        .security_leds(security_leds)
    );
endmodule

