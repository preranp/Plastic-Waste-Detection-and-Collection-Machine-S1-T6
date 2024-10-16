# Plastic Waste Detection And Collection Machine

<!-- First Section -->
## Team Details
<details>
  <summary>Detail</summary>

  > Semester: 3rd Sem B. Tech. CSE

  > Section: S1

  > Member-1: Datta L , 231CS119 , datta.231cs119@nitk.edu.in 

  > Member-2: Malla Chaitanya , 231CS134 , mallachaitanya.231cs134@nitk.edu.in

  > Member-3: Preran P , 231CS145 , preranp.231cs145@nitk.edu.in
</details>

<!-- Second Section -->
## Abstract
<details>
  <summary>Detail</summary>
  
	
Motivation: 

Garbage (plastic waste) management poses a huge challenge both in industry
and in urban areas for most countries over the world.The rising number of plastic wastes in
the world has been impacting negatively, due to lack of proper management of wastes.Though
today there exist several technologies of plastic collection, disposal and recycling, a more
efficient method is required in order to maintain a green, safe, and healthy environment.

	
Problem Statement:

Design and Implementation of a efficient machine using digital circuits
that detects and collects the plastic wastes from the environment.


Features:
   
1.FSM Control: Different states of the machine are controlled, allowing transitions based
on input and operational conditions.

2.Diagnostic Logic Circuit: Verifies that all the switches and the sensors are functioning properly.

3.Plastic Detection Switch: Activates the collection mechanism when plastic is detected.

4.Obstacle Detection Switch: Stops the collection and navigates around obstacles.

5.Waste Bin Full Detection: Signals when the collection bin is full, prompting action.

6.Plastic Count Circuit: Counts the pieces of plastic collected to make decisions on collection
actions.

7.Waste Collection Control Logic: Coordinates the actions that are taken when collecting
waste.

8.Sequential Timing Circuit for Collection Duration: Manages the duration of the collection
process to optimize operations.

9.Output Indicators: Provides visual feedback on the robot’s operational status.

10.External Reset Switch: Allows the user to reset the system when needed.
</details>

<!-- Third Section -->
## Functional Block Diagram
<details>
  <summary>Detail</summary>
  <img src="Snapshots/ddsnew.jpg">



   
</details>

<!-- Fourth Section -->
## Working
<details>
  <summary>Detail</summary>

   ### DESCRIPTION


### DESIGN:



### Truth Table:





</details>

<!-- Fifth Section -->
## Logisim Circuit Diagram
<details>
  <summary>Detail</summary>

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/S1-T6_logism.png">
 
  

</details>

<!-- Sixth Section -->
## Verilog Code
<details>
  <summary>Detail</summary>


``` 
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
```	

---
### Test bench File

```
// PLASTIC WASTE DETECTION AND COLLECTION SYSTEM
//S1_T6
//1. 231CS119 , Datta L , datta.231cs19@nitk.edu.in , 8431468861
//2. 231CS134 , Malla Chaitanya , chaitanyamalla.231cs134@nitk.edu.in ,6309030276
//3. 231CS145 , Preran P , preranp.231cs145@nitk.edu.in , 7411733278
module Plastic_Collection_System_tb;
    // Inputs
    reg clk;
    reg reset;
    reg plastic_detected;
    reg obstacle_detected;

    // Outputs
    wire [6:0] plastic_count_display;  // 7-segment display representation of plastic count
    wire bin_full_led;
    wire collecting_active;
    wire self_diagnostic_active;

    integer decoded_plastic_count;

    Plastic_Collection_System uut (
        .clk(clk),
        .reset(reset),
        .plastic_detected(plastic_detected),
        .obstacle_detected(obstacle_detected),
        .plastic_count_display(plastic_count_display),
        .bin_full_led(bin_full_led),
        .collecting_active(collecting_active),
        .self_diagnostic_active(self_diagnostic_active)
    );

    always #5 clk = ~clk;

    // Function to decode the active-low 7-segment display output into a decimal value
    always @(*) begin
        case (plastic_count_display)
            7'b1000000: decoded_plastic_count = 0;  // '0'
            7'b1111001: decoded_plastic_count = 1;  // '1'
            7'b0100100: decoded_plastic_count = 2;  // '2'
            7'b0110000: decoded_plastic_count = 3;  // '3'
            7'b0011001: decoded_plastic_count = 4;  // '4'
            7'b0010010: decoded_plastic_count = 5;  // '5'
            7'b0000010: decoded_plastic_count = 6;  // '6'
            7'b1111000: decoded_plastic_count = 7;  // '7'
            7'b0000000: decoded_plastic_count = 8;  // '8'
            7'b0010000: decoded_plastic_count = 9;  // '9'
            default: decoded_plastic_count = 10;    // Error state
        endcase
    end

    initial begin

        clk = 0;
        reset = 1;
        plastic_detected = 0;
        obstacle_detected = 0;

        // global reset
        #10;
        reset = 0;

        // Test case 1: System reset and idle state
        #10;
        $display("\nTest Case 1: System Reset");
        $display("Current State: Idle");
        $display("Plastic Count (Decimal): %0d", decoded_plastic_count);
        $display("Bin Full LED: %b", bin_full_led);
        $display("Collecting Active: %b", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);

        // Test case 2: Plastic detected, no obstacle, bin not full
        plastic_detected = 1;
        #20; // collection initiated
        plastic_detected = 0; // plastic detection is stopped after collection is initiated
        #10; // time to process and increment plastic count
        $display("Test Case 2: Plastic Detected");
        $display("Current State: Collecting");
        $display("Plastic Count (Decimal): %0d", decoded_plastic_count);
        $display("Bin Full LED: %b", bin_full_led);
        $display("Collecting Active: %b", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);

        // Test case 3: Plastic detected, obstacle detected
        plastic_detected = 1;
        obstacle_detected = 1;
        #20; // detection and handling
        plastic_detected = 0;
        obstacle_detected = 0;
        $display("Test Case 3: Obstacle Detected");
        $display("Current State: Obstacle Detected");
        $display("Plastic Count (Decimal): %0d (No increment)", decoded_plastic_count);
        $display("Bin Full LED: %b", bin_full_led);
        $display("Collecting Active: %b", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);


        // Test case 4: Obstacle detected while collecting
        plastic_detected = 1;
        obstacle_detected = 1;
        #20; // obstacle handling
        plastic_detected = 0;
        obstacle_detected = 0;
        $display("Test Case 4: Obstacle Detected While Collecting");
        $display("Plastic Count (Decimal): %0d (No increment)", decoded_plastic_count);
        $display("Bin Full LED: %b", bin_full_led);
        $display("Collecting Active: %b", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);

        // Test case 5: Collection duration timing
        plastic_detected = 1;  // Starting collection
        #100;  // time for collection process to complete
        plastic_detected = 0;  // collection stopped
        $display("Test Case 5: Collection Duration Timing");
        $display("Plastic Count (Decimal): %0d", decoded_plastic_count);
        $display("Bin Full LED: %b", bin_full_led);
        $display("Collecting Active: %b", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);

        // Test case 6: multiple plastic detections until bin is full (Bin Full Test)
        repeat (9) begin
            plastic_detected = 1;
            #10; // Plastic detected
            plastic_detected = 0;
            #10;
        end
        // detecting 10th plastic to trigger bin full
        plastic_detected = 1;
        #10;
        plastic_detected = 0;
        $display("Test Case 6: Bin Full Condition");
        $display("Plastic Count (Decimal): %0d ", decoded_plastic_count);
        $display("Bin Full LED: %b ", bin_full_led);
        $display("Collecting Active: %b ", collecting_active);
        $display("Self-Diagnostic Active: %b\n", self_diagnostic_active);

        #40;
        $finish;
    end
endmodule

```


 </details>

 ## References
 <details>
  <summary>Detail</summary>

  1. Digital Design (3rd Ed) Morris Mano.pdf

     https://ia800607.us.archive.org/3/items/DigitalLogicAndComputerDesignByM.MorrisMano2ndEdition/Digital%20Logic%20And%20Computer%20Design%20By%20M.%20Morris%20Mano%20%282nd%20Edition%29.pdf

  2 . https://www.ijert.org/design-and-development-of-an-affordable-ocean-waste-collecting-robot

  3.https://msaeng.journals.ekb.eg/article_291921_6243c0e60054f2220e61704c327b78a1.pdf




 

</details>
