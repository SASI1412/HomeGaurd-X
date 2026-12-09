`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 20:37:22
// Design Name: 
// Module Name: tb_light_controller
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


module tb_light_controller;

    reg clk;
    reg reset;
    reg [7:0] light_level;
    reg [7:0] light_threshold;

    wire room_lights;

    light_controller uut (
        .clk(clk),
        .reset(reset),
        .light_level(light_level),
        .light_threshold(light_threshold),
        .room_lights(room_lights)
    );

    always #10 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        light_level = 0;
        light_threshold = 40;

        #50 reset = 0;
        #100 light_level = 60;  
        #100 light_level = 20;  
        #100 light_level = 50;  

        #100 $finish;
    end
endmodule
