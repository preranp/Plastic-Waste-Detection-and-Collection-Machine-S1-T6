// D Flip-Flop Module
module DFlipFlop(input clk, input reset, input D, output reg Q);
    always @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 0;
        else
            Q <= D;
    end
endmodule

// SR Latch Module for Timing
module SR_Latch(input S, input R, output Q, output Qbar);
    nor(Q, R, Qbar);
    nor(Qbar, S, Q);
endmodule

// Plastic Detection Module
module PlasticDetection(input sensor_signal, output plastic_detected);
    assign plastic_detected = sensor_signal;
endmodule

// Plastic Counter Module
module PlasticCounter(input clk, input reset, input enable, output [3:0] count);
    wire [3:0] Q;
    
    DFlipFlop dff0 (.clk(clk), .reset(reset), .D(Q[0] ^ enable), .Q(Q[0]));  // LSB flip-flop
    DFlipFlop dff1 (.clk(clk), .reset(reset), .D(Q[1] ^ (Q[0] & enable)), .Q(Q[1]));  // Second flip-flop
    DFlipFlop dff2 (.clk(clk), .reset(reset), .D(Q[2] ^ (Q[1] & Q[0] & enable)), .Q(Q[2]));  // Third flip-flop
    DFlipFlop dff3 (.clk(clk), .reset(reset), .D(Q[3] ^ (Q[2] & Q[1] & Q[0] & enable)), .Q(Q[3]));  // MSB flip-flop

    assign count = Q;
endmodule

// Bin Full Detection Module
module BinFullDetection(input [3:0] count, output bin_full);
    assign bin_full = (count == 4'b1010);  // Bin full when count is 10
endmodule

// Obstacle Detection Module
module ObstacleDetection(input sensor_signal, output obstacle_detected);
    assign obstacle_detected = sensor_signal;
endmodule

// Self-Diagnostic Check Module
module SelfDiagnosticCheck(input plastic_detected, input bin_full, input obstacle_detected, output system_ready);
    wire temp;
    nor (temp, bin_full, obstacle_detected);
    and (system_ready, temp, plastic_detected);
endmodule

// Sequential Timing Logic
module SequentialTiming(input clk, input reset, input enable, output timeout);
    wire S, R, Q, Qbar;
    
    SR_Latch sr_latch (.S(enable), .R(reset), .Q(Q), .Qbar(Qbar));

    wire nand1_out, nand2_out, nand3_out, nand4_out;
    nand (nand1_out, Q, clk);
    nand (nand2_out, nand1_out, clk);
    nand (nand3_out, nand2_out, clk);
    nand (nand4_out, nand3_out, clk);
    
    nand (timeout, nand4_out, Qbar);
endmodule

// FSM Control Module
module FSMControl(
    input clk,
    input reset,
    input system_ready,
    input bin_full,
    input obstacle_detected,
    output [1:0] state
);
    wire S1, S0;
    wire NS1, NS0;
    wire timeout;
    // Sequential Timing Logic integrated
    SequentialTiming timing (.clk(clk), .reset(reset), .enable(S0 && ~S1), .timeout(timeout));

    wire temp1, temp2;
    and (temp1, S0, bin_full); 
    and (temp2, S1, obstacle_detected);
    or (NS1, temp1, temp2);

    wire not_S1, not_obstacle_detected, temp3, temp4;
    not (not_S1, S1);
    and (temp3, not_S1, system_ready);
    not (not_obstacle_detected, obstacle_detected);
    and (temp4, S1, not_obstacle_detected);
    or (NS0, temp3, temp4);

    // Timeout condition for returning to IDLE
    or (NS0, NS0, timeout);

    // D Flip-Flops for state storage
    DFlipFlop dff1 (.clk(clk), .reset(reset), .D(NS1), .Q(S1));
    DFlipFlop dff0 (.clk(clk), .reset(reset), .D(NS0), .Q(S0));

    // Assign output state
    assign state = {S1, S0};
endmodule

// 7-Segment Decoder
module SevenSegmentDecoder(input [3:0] count, output [6:0] segment_output);

endmodule

// User Feedback and Indicators
module UserFeedback(
    input bin_full,
    input obstacle_detected,
    input [3:0] count,
    output bin_full_led,
    output obstacle_led,
    output [6:0] segment_output
);
    assign bin_full_led = bin_full;  // LED lights up if bin is full
    assign obstacle_led = obstacle_detected;  // LED lights up if an obstacle is detected

    // 7-Segment Decoder (assumes active-low)
    SevenSegmentDecoder decoder (.count(count), .segment_output(segment_output));
endmodule

// Final Integrated Plastic Collection System
module PlasticCollectionSystem(
    input clk,
    input reset,
    input plastic_sensor,
    input obstacle_sensor,
    output bin_full_led,
    output obstacle_led,
    output [6:0] segment_output,
    output [1:0] state
);
    wire plastic_detected, obstacle_detected, system_ready, bin_full;
    wire [3:0] plastic_count;

    // Instantiate all modules
    PlasticDetection plastic_detect (.sensor_signal(plastic_sensor), .plastic_detected(plastic_detected));

    ObstacleDetection obstacle_detect (.sensor_signal(obstacle_sensor), .obstacle_detected(obstacle_detected));

    PlasticCounter counter (.clk(clk), .reset(reset), .enable(system_ready), .count(plastic_count));

    BinFullDetection bin_full_detect (.count(plastic_count), .bin_full(bin_full));

    SelfDiagnosticCheck self_diagnose (.plastic_detected(plastic_detected), .bin_full(bin_full), .obstacle_detected(obstacle_detected), .system_ready(system_ready));

    FSMControl fsm_control (.clk(clk), .reset(reset), .system_ready(system_ready), .bin_full(bin_full), .obstacle_detected(obstacle_detected), .state(state));

    UserFeedback feedback (.bin_full(bin_full), .obstacle_detected(obstacle_detected), .count(plastic_count), .bin_full_led(bin_full_led), .obstacle_led(obstacle_led), .segment_output(segment_output));


endmodule
