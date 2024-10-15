// PLASTIC WASTE DETECTION AND COLLECTION SYSTEM
//S1_T6
//1. 231CS119 , Datta L , datta.231cs19@nitk.edu.in , 8431468861
//2. 231CS134 , Malla Chaitanya , chaitanyamalla.231cs134@nitk.edu.in ,6309030276
//3. 231CS145 , Preran P , preranp.231cs145@nitk.edu.in , 7411733278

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

    // Instantiating Self-Diagnostic Logic
    Self_Diagnostic diagnostic_unit (
        .clk(clk),
        .reset(reset),
        .plastic_detected(plastic_detected),
        .obstacle_detected(obstacle_detected),
        .bin_full(bin_full),
        .system_ready(system_ready)
    );

    assign self_diagnostic_active = system_ready;

    // Instantiating FSM Control Unit with Self-Diagnostic Logic
    FSM_Control_Unit fsm (
        .clk(clk),
        .reset(reset),
        .plastic_detected(plastic_detected),
        .obstacle_detected(obstacle_detected),
        .bin_full(bin_full),
        .system_ready(system_ready),
        .state(fsm_state)
    );

    // FSM outputs 'collecting' when in COLLECTING state
    assign collecting = (fsm_state == 3'b001);

    // Instantiating Plastic Count Circuit
    Plastic_Count_Circuit plastic_counter (
        .clk(clk),
        .reset(reset),
        .plastic_detected(plastic_detected),
        .collecting_active(collecting), // Pass collecting signal
        .obstacle_detected(obstacle_detected), // Pass obstacle detection signal
        .plastic_count(plastic_count)
    );

    // Instantiating Waste Bin Full Detection Circuit
    Bin_Full_Detection bin_detection (
        .plastic_count(plastic_count),
        .bin_full(bin_full)
    );

    // Instantiating Collection Mechanism
    Collection_Mechanism collection_mech (
        .clk(clk),
        .reset(reset),
        .collecting(collecting),
        .collecting_active(collecting_active)
    );

    // Instantiating Output Indicators
    Output_Indicators output_ind (
        .plastic_count(plastic_count),
        .bin_full(bin_full),
        .collecting_active(collecting_active),
        .bin_full_led(bin_full_led),
        .plastic_count_display(plastic_count_display)
    );

endmodule

// Plastic Count Circuit
module Plastic_Count_Circuit(
    input wire clk,
    input wire reset,
    input wire plastic_detected,
    input wire collecting_active,
    input wire obstacle_detected,
    output reg [3:0] plastic_count
);

    always @(posedge clk or posedge reset) begin
        if (reset) 
            plastic_count <= 4'b0000; // Resetting the count
        else if (plastic_detected && collecting_active && !obstacle_detected) begin // Incrementing only if collecting is active and no obstacle is detected
            if (plastic_count < 4'b1010) // Incrementing only if less than 10
                plastic_count <= plastic_count + 1;
        end
    end
endmodule

// Self Diagnostic Logic
module Self_Diagnostic (
    input wire clk,
    input wire reset,
    input wire plastic_detected,
    input wire obstacle_detected,
    input wire bin_full,
    output reg system_ready
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            system_ready <= 0;
        end else begin
            // System is ready if no obstacles are present and bin is not full
            if (!obstacle_detected && !bin_full) begin
                system_ready <= 1;
            end else begin
                system_ready <= 0;
            end
        end
    end
endmodule

// FSM Control Unit
module FSM_Control_Unit(
    input wire clk,
    input wire reset,
    input wire plastic_detected,
    input wire obstacle_detected,
    input wire bin_full,
    input wire system_ready,
    output reg [2:0] state
);

    // State Encoding
    parameter IDLE = 3'b000, 
              COLLECTING = 3'b001, 
              OBSTACLE = 3'b010, 
              BIN_FULL = 3'b011; 

    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE; // Reset to IDLE state
        else begin
            case (state)
                IDLE: begin
                    // Collecting if system is ready and plastic is detected
                    if (plastic_detected && system_ready)
                        state <= COLLECTING;
                    else if (bin_full)
                        state <= BIN_FULL;
                    else if (obstacle_detected)
                        state <= OBSTACLE;
                end

                COLLECTING: begin
                    if (bin_full)
                        state <= BIN_FULL;
                    else if (obstacle_detected)
                        state <= OBSTACLE;
                end

                OBSTACLE: begin
                    if (!obstacle_detected)
                        state <= IDLE;
                end

                BIN_FULL: begin
                    // Being in bin full state until reset
                end

                default: state <= IDLE;
            endcase
        end
    end
endmodule

// Bin Full Detection Circuit
module Bin_Full_Detection(
    input wire [3:0] plastic_count,
    output reg bin_full
);

    parameter BIN_CAPACITY = 4'b1010; // Bin capacity is of 10 plastics

    always @(*) begin
        if (plastic_count >= BIN_CAPACITY)
            bin_full = 1'b1;
        else
            bin_full = 1'b0;
    end
endmodule

// Collection Mechanism Module
module Collection_Mechanism(
    input wire clk,
    input wire reset,
    input wire collecting,
    output reg collecting_active
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            collecting_active <= 1'b0;
        else if (collecting)
            collecting_active <= 1'b1;
        else
            collecting_active <= 1'b0;
    end
endmodule

// Output Indicators Module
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

// Seven Segment Decoder for Displaying Plastic Count
module Seven_Segment_Decoder(
    input [3:0] binary,
    output reg [6:0] segments
);
    always @(*) begin
        case (binary)
            4'b0000: segments = 7'b1000000; // 0
            4'b0001: segments = 7'b1111001; // 1
            4'b0010: segments = 7'b0100100; // 2
            4'b0011: segments = 7'b0110000; // 3
            4'b0100: segments = 7'b0011001; // 4
            4'b0101: segments = 7'b0010010; // 5
            4'b0110: segments = 7'b0000010; // 6
            4'b0111: segments = 7'b1111000; // 7
            4'b1000: segments = 7'b0000000; // 8
            4'b1001: segments = 7'b0010000; // 9
            default: segments = 7'b1111111; // Blank
        endcase
    end
endmodule 