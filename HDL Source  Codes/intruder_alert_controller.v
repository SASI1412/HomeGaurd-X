`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 20:57:49
// Design Name: 
// Module Name: intruder_alert_controller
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


module intruder_alert_controller (
    input  wire clk,
    input  wire reset,
    input  wire motion_detected,
    output reg  buzzer_on,
    output reg  security_leds
);

    parameter integer CLK_FREQ = 50_000_000;
    parameter integer BUZZER_TIME = 1;

    localparam integer BUZZER_COUNT_MAX = CLK_FREQ * BUZZER_TIME;
    localparam IDLE   = 2'b00;
    localparam BUZZER = 2'b01;
    localparam BLINK  = 2'b10;
    reg [1:0] current_state, next_state;
    reg [31:0] counter;
    reg led_toggle;
    always @(posedge clk) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
            led_toggle <= 0;
        end else begin
            current_state <= next_state;
            
            if (current_state == BUZZER)
                counter <= counter + 1;
            else
                counter <= 0;

            if (current_state == BLINK)
                led_toggle <= ~led_toggle;
            else
                led_toggle <= 0;
        end
    end
    always @(*) begin
        buzzer_on = 0;
        security_leds = 0;
        next_state = current_state;

        case (current_state)
            IDLE: begin
                if (motion_detected)
                    next_state = BUZZER;
            end

            BUZZER: begin
                buzzer_on = 1;
                if (counter >= BUZZER_COUNT_MAX)
                    next_state = BLINK;
            end

            BLINK: begin
                security_leds = led_toggle;
                if (!motion_detected)
                    next_state = IDLE;
            end
        endcase
    end

endmodule
