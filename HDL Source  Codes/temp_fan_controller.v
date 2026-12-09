`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.01.2026 12:34:54
// Design Name: 
// Module Name: temp_fan_controller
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


module temp_fan_controller(
    input wire clk,
    input wire reset,
    input wire[7:0] temp_value,
    input wire[7:0] temp_threshold,
    output reg fan_on,
    output reg overheat_alarm 
    );
    parameter integer CLK_FREQ = 50_000_000;
    parameter integer ALARM_TIME = 2;
    localparam integer ALARM_COUNT_MAX = CLK_FREQ*ALARM_TIME;
    
    reg [31:0] alarm_counter;
    reg alarm_active;
    always @(posedge clk) begin
        if(reset) begin
        fan_on <= 0;
        overheat_alarm <= 0;
        alarm_counter <= 0;
        alarm_active <= 0;
    end
    else begin 
        if (temp_value > temp_threshold) begin
            fan_on <= 1;
            if(!alarm_active) begin 
                alarm_active <= 1;
                alarm_counter <= 0;
                overheat_alarm <= 1;
                end
            else if(alarm_counter < ALARM_COUNT_MAX)begin
                alarm_counter <= alarm_counter + 1;
                overheat_alarm <=1;
                end
            else begin
                overheat_alarm <= 0;
                end
           end
        else begin
            fan_on <= 0;
            overheat_alarm <= 0;
            alarm_counter <= 0;
            alarm_active <= 0;
         end
       end
     end  
endmodule
