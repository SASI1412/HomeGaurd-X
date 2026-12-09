`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.01.2026 23:10:29
// Design Name: 
// Module Name: light_controller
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


module light_controller(
    input wire clk,
    input wire reset,
    input wire[7:0] light_level,
    input wire[7:0] light_threshold,
    output reg room_lights
    );
    always @(posedge clk) begin
        if(reset)begin
            room_lights <= 1'b0;
            end
        else begin
         if(light_level<light_threshold)
             room_lights <= 1'b1;
          else
            room_lights <= 1'b0;
         end
     end
endmodule