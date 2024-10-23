module Plastic_Collection_System(
    input wire clk,
    input wire reset,
    input wire plastic_detected,
    input wire obstacle_detected,
    output wire [6:0] plastic_count_display,
    output wire bin_full_led,
    output wire collecting_active,
    output wire self_diagnostic_active
);

    // Internal signals
    wire [3:0] plastic_count;
    wire bin_full;
    wire [2:0] fsm_state;
    wire collecting;
    wire system_ready;

    // Self-Diagnostic Logic Gate-Level
    Self_Diagnostic diagnostic_unit (
        .plastic_detected(plastic_detected),
        .obstacle_detected(obstacle_detected),
        .bin_full(bin_full),
        .system_ready(system_ready)
    );

    assign self_diagnostic_active = system_ready;

    // FSM Control Unit Gate-Level
    FSM_Control_Unit fsm (
        .plastic_detected(plastic_detected),
        .obstacle_detected(obstacle_detected),
        .bin_full(bin_full),
        .system_ready(system_ready),
        .state(fsm_state)
    );

    // FSM outputs 'collecting' when in COLLECTING state
    assign collecting = (fsm_state == 3'b001);

    // Plastic Count Circuit Gate-Level
    Plastic_Count_Circuit plastic_counter (
        .clk(clk),
        .reset(reset),
        .plastic_detected(plastic_detected),
        .collecting_active(collecting),
        .obstacle_detected(obstacle_detected),
        .plastic_count(plastic_count)
    );

    // Bin Full Detection Gate-Level
    Bin_Full_Detection bin_detection (
        .plastic_count(plastic_count),
        .bin_full(bin_full)
    );

    // Collection Mechanism Gate-Level
    Collection_Mechanism collection_mech (
        .clk(clk),
        .reset(reset),
        .collecting(collecting),
        .collecting_active(collecting_active)
    );

    // Output Indicators Gate-Level
    Output_Indicators output_ind (
        .plastic_count(plastic_count),
        .bin_full(bin_full),
        .collecting_active(collecting_active),
        .bin_full_led(bin_full_led),
        .plastic_count_display(plastic_count_display)
    );

endmodule

// Self Diagnostic Gate-Level Implementation
module Self_Diagnostic (
    input wire plastic_detected,
    input wire obstacle_detected,
    input wire bin_full,
    output wire system_ready
);
    wire not_obstacle, not_bin_full, and_ready;

    // system_ready = !obstacle_detected && !bin_full
    not (not_obstacle, obstacle_detected);
    not (not_bin_full, bin_full);
    and (system_ready, not_obstacle, not_bin_full);
endmodule

// FSM Control Unit Gate-Level Implementation
module FSM_Control_Unit(
    input wire plastic_detected,
    input wire obstacle_detected,
    input wire bin_full,
    input wire system_ready,
    output wire [2:0] state
);
    wire collecting_state, idle_state, obstacle_state;

    // State encoding logic using logic gates
    // Logic conditions for transitioning between states
    assign idle_state = (plastic_detected && system_ready) ? 3'b001 : (bin_full) ? 3'b011 : (obstacle_detected) ? 3'b010 : 3'b000;
    assign collecting_state = (bin_full) ? 3'b011 : (obstacle_detected) ? 3'b010 : 3'b001;
    assign obstacle_state = (!obstacle_detected) ? 3'b000 : 3'b010;

    // Output state based on transitions
    assign state = (reset) ? 3'b000 : (idle_state || collecting_state || obstacle_state);
endmodule

// Plastic Count Circuit Gate-Level Implementation
module Plastic_Count_Circuit(
    input wire clk,
    input wire reset,
    input wire plastic_detected,
    input wire collecting_active,
    input wire obstacle_detected,
    output wire [3:0] plastic_count
);
    // Use D Flip-Flops for counting logic
    wire inc_enable;
    wire [3:0] count;

    // Increment logic: plastic_detected && collecting_active && !obstacle_detected
    and (inc_enable, plastic_detected, collecting_active);
    not (obstacle_not, obstacle_detected);
    and (enable_increment, inc_enable, obstacle_not);

    // Using a simple 4-bit binary up counter with enable
    Counter_4bit plastic_counter (
        .clk(clk),
        .reset(reset),
        .enable(enable_increment),
        .q(count)
    );

    assign plastic_count = count;
endmodule

// 4-bit Binary Up Counter with Enable
module Counter_4bit(
    input wire clk,
    input wire reset,
    input wire enable,
    output wire [3:0] q
);
    wire [3:0] d;
    wire [3:0] q_not;

    // Flip-flops for each bit
    DFF bit0 (.clk(clk), .reset(reset), .d(d[0]), .q(q[0]), .q_not(q_not[0]));
    DFF bit1 (.clk(clk), .reset(reset), .d(d[1]), .q(q[1]), .q_not(q_not[1]));
    DFF bit2 (.clk(clk), .reset(reset), .d(d[2]), .q(q[2]), .q_not(q_not[2]));
    DFF bit3 (.clk(clk), .reset(reset), .d(d[3]), .q(q[3]), .q_not(q_not[3]));

    // Counter logic
    assign d[0] = enable ? ~q[0] : q[0];
    assign d[1] = enable ? (q[0] ? ~q[1] : q[1]) : q[1];
    assign d[2] = enable ? (q[0] && q[1] ? ~q[2] : q[2]) : q[2];
    assign d[3] = enable ? (q[0] && q[1] && q[2] ? ~q[3] : q[3]) : q[3];
endmodule

// D Flip-Flop Module
module DFF(
    input wire clk,
    input wire reset,
    input wire d,
    output wire q,
    output wire q_not
);
    wire n1, n2;

    // DFF logic
    nand (n1, clk, d);
    nand (n2, clk, ~d);
    nand (q, n1, q_not);
    nand (q_not, n2, q);
endmodule

// Bin Full Detection Gate-Level Implementation
module Bin_Full_Detection(
    input wire [3:0] plastic_count,
    output wire bin_full
);
    wire [3:0] threshold;
    wire bin_full_internal;

    // Comparing plastic_count >= BIN_CAPACITY (10)
    assign threshold = 4'b1010;
    assign bin_full_internal = (plastic_count >= threshold);

    assign bin_full = bin_full_internal;
endmodule

// Collection Mechanism Gate-Level Implementation
module Collection_Mechanism(
    input wire clk,
    input wire reset,
    input wire collecting,
    output wire collecting_active
);
    wire clk_not;

    // Collecting logic
    not (clk_not, clk);
    and (collecting_active, collecting, clk_not);
endmodule

// Output Indicators Gate-Level Implementation
module Output_Indicators(
    input wire [3:0] plastic_count,
    input wire bin_full,
    input wire collecting_active,
    output wire bin_full_led,
    output wire [6:0] plastic_count_display
);
    // Bin Full Indicator
    assign bin_full_led = bin_full;

    // 7-Segment Display Decoder for plastic count
    Seven_Segment_Decoder plastic_count_decoder (
        .binary(plastic_count),
        .segments(plastic_count_display)
    );
endmodule

// Seven Segment Decoder Gate-Level Implementation

module SevenSegmentDecoder(input [3:0] binary_in, output [6:0] segment_output);

    wire A = binary_in[3];
    wire B = binary_in[2];
    wire C = binary_in[1];
    wire D = binary_in[0];

    // Segment 'a'
    wire notB, notD, B_and_notD, notA_and_notC, notA_and_C_and_notD;
    not (notB, B);
    not (notD, D);
    and (B_and_notD, B, notD);
    and (notA_and_notC, ~A, ~C);
    and (notA_and_C_and_notD, ~A, C, notD);
    or (segment_output[0], B_and_notD, notA_and_notC, notA_and_C_and_notD, A);

    // Segment 'b'
    wire notA_and_C, B_and_C, notB_and_notD;
    and (notA_and_C, ~A, C);
    and (B_and_C, B, C);
    and (notB_and_notD, ~B, ~D);
    or (segment_output[1], notA_and_C, B_and_C, A, notB_and_notD);

    // Segment 'c'
    wire C_or_D, A_and_C;
    or (C_or_D, C, D);
    and (A_and_C, A, C);
    or (segment_output[2], ~A, C_or_D, A_and_C);

    // Segment 'd'
    wire notB_and_notC_and_notD, B_and_notC_and_notD, C_and_notD;
    and (notB_and_notC_and_notD, ~B, ~C, ~D);
    and (B_and_notC_and_notD, B, ~C, ~D);
    and (C_and_notD, C, ~D);
    or (segment_output[3], A, notB_and_notC_and_notD, B_and_notC_and_notD, C_and_notD);

    // Segment 'e'
    wire B_and_notD_or_notC, A_and_notC;
    and (B_and_notD_or_notC, B, ~D);
    and (A_and_notC, A, ~C);
    or (segment_output[4], ~A, B_and_notD_or_notC, A_and_notC);

    // Segment 'f'
    wire A_and_B, notA_and_notC_and_notD;
    and (A_and_B, A, B);
    and (notA_and_notC_and_notD, ~A, ~C, ~D);
    or (segment_output[5], ~A, notB, notA_and_notC_and_notD, A_and_B);

    // Segment 'g'
    wire B_and_C, A_and_notC_and_notD;
    and (B_and_C, B, C);
    and (A_and_notC_and_notD, A, ~C, ~D);
    or (segment_output[6], ~A, B_and_C, A_and_notC_and_notD);

endmodule
