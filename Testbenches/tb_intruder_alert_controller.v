`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 21:02:55
// Design Name: 
// Module Name: tb_intruder_alert_controller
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


`timescale 1ns / 1ps

module tb_intruder_alert_controller;
    reg clk;
    reg reset;
    reg motion_detected;
    wire buzzer_on;
    wire security_leds;
    intruder_alert_controller #(
        .CLK_FREQ(10),
        .BUZZER_TIME(1)
    ) uut (
        .clk(clk),
        .reset(reset),
        .motion_detected(motion_detected),
        .buzzer_on(buzzer_on),
        .security_leds(security_leds)
    );
    always #10 clk = ~clk;
    initial begin
        clk = 0;
        reset = 1;
        motion_detected = 0;
        #50 reset = 0;
        #100 motion_detected = 1;
        #300 motion_detected = 0;
        #200 $finish;
    end
endmodule
