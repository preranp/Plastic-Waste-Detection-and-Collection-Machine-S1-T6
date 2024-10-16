# Plastic Waste Detection And Collection Machine

<!-- First Section -->
## Team Details
<details>
  <summary>Detail</summary>

## Semester: 3rd Sem B. Tech. CSE
## Section: S1

### Members
- **Member-1**: Datta L  
  - **Roll No**: 231CS119  
  - **Email**: [datta.231cs119@nitk.edu.in](mailto:datta.231cs119@nitk.edu.in)

- **Member-2**: Malla Chaitanya  
  - **Roll No**: 231CS134  
  - **Email**: [mallachaitanya.231cs134@nitk.edu.in](mailto:mallachaitanya.231cs134@nitk.edu.in)

- **Member-3**: Preran P  
  - **Roll No**: 231CS145  
  - **Email**: [preranp.231cs145@nitk.edu.in](mailto:preranp.231cs145@nitk.edu.in)

</details>

<!-- Second Section -->
## Abstract
<details>
  <summary>Detail</summary>
  
	
# Motivation

Garbage (plastic waste) management poses a huge challenge both in industry and in urban areas for most countries around the world. The rising number of plastic wastes has a negative impact due to the lack of proper management. Although several technologies for plastic collection, disposal, and recycling exist today, a more efficient method is required to maintain a green, safe, and healthy environment.

# Problem Statement

Design and implementation of an efficient machine using digital circuits that detects and collects plastic waste from the environment, handling various real world challenges.
# Features

1. **Plastic Detection and Collection**
   - Detects the presence of plastic items and initiates the collection process.

2. **Plastic Count**
   - Monitors and counts the number of plastic items collected using a dedicated counting circuit.

3. **Bin Full Detection**
   - Identifies when the collection bin is full and halts the collection process, activating the Bin Full LED, if bin emptied then resets the system.

4. **Obstacle Detection**
   - Detects obstacles in the collection path and pauses the collection process to prevent damage.

5. **Self-Diagnostic System**
   - Verifies the system’s readiness and enables active collection by checking that plastic detection is functioning, obstacle is not detected and bin is not full.

6. **Finite State Machine (FSM) Control**
   - Manages transitions between the different states: Idle, Collecting, Bin Full, and Obstacle.

7. **Sequential Timing**
   - Implements timing control to regulate the duration of the collection process.

8. **User Feedback (LED Indicators)**
   - Provides visual feedback to the user about the system status through LEDs for Bin Full and Obstacle detection.

9. **7-Segment Display for Plastic Count**
   - Displays the current count of collected plastic items on a 7-segment display.

10. **External Reset**
    - Allows for an external reset of the system to clear current states and restart the operation.

11. **Collection Active Control**
    - Determines when the collection mechanism should be active based on system conditions (e.g., Bin Full, Obstacle).

12. **Diagnostic Output Indicator**
    - Indicates the status of the self-diagnostic check (system ready or not).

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

# Plastic Collection System

The Plastic Collection System is designed to automate the collection of plastic items while handling various real-world challenges such as detecting obstacles, monitoring bin capacity, and performing self-diagnostics to ensure optimal operation. Below is a step-by-step description of how the system works:

## 1. System Initialization

When the system is powered on, it remains in an idle state.

An external reset button can be used to reset the system and initialize all counters and internal states to their default values.

## 2. Plastic Detection and Collection

The system constantly monitors for plastic detection using a sensor.

When a plastic item is detected, and the system passes the self-diagnostic checks, the system transitions from the IDLE state to the COLLECTING state.

In the COLLECTING state, the collection mechanism becomes active, and the plastic count increases with each detected item.

## 3. Plastic Count and Display

The plastic count circuit tracks the number of plastic items collected and stores the count in a 4-bit register.

This count is then displayed on a 7-segment display so that the current count is always visible to the user.

## 4. Bin Full Detection

As the plastic count increases, the system continuously checks if the bin is full. The bin full detection circuit compares the current plastic count with the bin's capacity (e.g., 10 items).

Once the plastic count reaches the bin’s capacity, the bin_full signal is asserted.

The system transitions to the BIN FULL state, halting the collection process, and lighting up the Bin Full LED to indicate that the bin needs to be emptied.

## 5. Obstacle Detection and Handling

The system also monitors for obstacles using sensors.

If an obstacle is detected during collection, the system transitions to the OBSTACLE state.

In this state, the collection process is paused, and the Obstacle LED is lit to indicate that an obstacle is preventing further collection.

Once the obstacle is cleared, the system returns to the IDLE state, ready to resume normal operation.

## 6. Self-Diagnostic Check

The system performs a self-diagnostic check using the Self-Diagnostic module. This check ensures that:

- Plastic detection is functional.
- No obstacle is detected.
- The bin is not full.

The result of this check is output as the `system_ready` signal. If all conditions are satisfied, the system is ready for operation.

If any condition fails, the system does not proceed with collection, preventing issues during operation.

## 7. Finite State Machine (FSM) Control

The system’s logic is controlled by a Finite State Machine (FSM) with the following states:

- **IDLE**: The system waits for plastic detection.
- **COLLECTING**: The system actively collects plastic and increments the plastic count.
- **OBSTACLE**: Collection is paused due to an obstacle. The system waits until the obstacle is cleared.
- **BIN FULL**: The system halts collection because the bin is full.

Transitions between these states occur based on the conditions mentioned above, ensuring smooth operation.

## 8. Sequential Timing

A timing mechanism ensures that the collection process is regulated, controlling the duration of each collection operation.

The Sequential Timing Circuit is activated during the COLLECTING state to ensure that the collection mechanism stops after a predefined amount of time or based on external events (such as an obstacle).

## 9. Collection Control Logic

The system uses control logic to determine when the collection mechanism should be active or inactive based on inputs such as obstacle detection, bin full status, and system readiness.

If any adverse conditions are detected (e.g., bin full, obstacle), the collection mechanism is deactivated to prevent further issues.

## 10. User Feedback and Indicators

LED Indicators provide feedback to the user on the system’s status:

- System Ready LED lights up when self diagnostic is successful.
- COLLECTION active LED lights up when collection is feasible.
- Bin Full LED lights up when the bin is full.
- Obstacle LED lights up when an obstacle is detected.
- The 7-segment display shows the current number of plastic items collected.

### DESIGN:

The Plastic Collection System you described requires a combination of sensors, logic circuits, finite state machines (FSMs), and display elements. Here's a breakdown of the design for each part, with suggestions on how to approach the circuit design.

1. System Initialization
Components: External Reset Button, Flip-Flop
Purpose: To reset all the counters and the FSM state to an idle state when the system starts.
Design:
Use an external push button connected to a flip-flop (D flip-flop or SR flip-flop) to reset all the other counters and registers.
The reset signal will initialize the FSM to the idle state and clear the plastic count register.
2. Plastic Detection and Collection
Components: Plastic Sensor, AND Gate, Flip-Flops (for FSM), Counter
Purpose: Detect plastic using a sensor and transition from the IDLE state to the COLLECTING state.
Design:
Use a switch or sensor to simulate plastic detection.
Input to an AND gate that also takes the self-diagnostic check signal (system_ready).
The AND gate’s output will transition the FSM to the COLLECTING state, and the plastic counter will increment.
3. Plastic Count and 7-Segment Display
Components: 4-bit Counter, 7-Segment Decoder
Purpose: Store and display the plastic count.
Design:
Use a 4-bit counter to track the number of plastic items collected.
The counter output is connected to a 7-segment decoder (BCD to 7-segment decoder IC such as 7447) for display.
Since your 7-segment display is active-low, ensure the decoder is designed accordingly.
4. Bin Full Detection
Components: Comparator, LED Indicator
Purpose: Compare the plastic count with a predefined maximum and light up the bin full LED.
Design:
Use a 4-bit comparator to compare the plastic count (from the counter) with a preset value (e.g., 10).
If the count matches or exceeds this value, the comparator’s output lights up the "Bin Full" LED and disables the collection mechanism by sending a signal to the FSM to transition to the BIN FULL state.
5. Obstacle Detection and Handling
Components: Obstacle Sensor, Flip-Flops (FSM)
Purpose: Detect obstacles and transition to the OBSTACLE state.
Design:
Use a switch or sensor to simulate obstacle detection.
This sensor’s output will transition the FSM to the OBSTACLE state, pausing collection.
Once the obstacle is cleared (sensor deactivated), the FSM transitions back to the IDLE state.
6. Self-Diagnostic Check
Components: AND/OR Gates, Diagnostic Logic
Purpose: Ensure the system is ready for operation before starting the collection.
Design:
Use logic gates (AND/OR) to combine signals from the plastic sensor, obstacle sensor, and bin full detector to determine if the system is ready.
The output of this logic will be the system_ready signal, which enables or disables the collection process.
7. FSM Control
Components: FSM, Flip-Flops, State Transitions
Purpose: Control the state transitions based on inputs (plastic detected, bin full, obstacle detected, etc.).
Design:
The FSM will have states like IDLE, COLLECTING, BIN FULL, OBSTACLE, and DIAGNOSTIC.
Use flip-flops (D flip-flops are commonly used) to store the current state.
Logic gates will be used to define the transition conditions between states (e.g., from COLLECTING to OBSTACLE when an obstacle is detected).
8. Sequential Timing Circuit
Components: Timer (e.g., Counter), Flip-Flop
Purpose: Ensure that the collection process is active for a defined period.
Design:
Use a timer circuit that triggers when the system is in the COLLECTING state.
After a set duration (or based on external events), the timer disables the collection process, transitioning the FSM back to IDLE.
9. Collection Control Logic
Components: AND/OR Gates, Flip-Flops
Purpose: Manage the activation and deactivation of the collection mechanism based on various inputs (e.g., bin full, obstacle).
Design:
The collection mechanism will only be activated if the system is ready (system_ready), no obstacles are detected, and the bin is not full.
Use AND gates to combine these signals and control the FSM transitions.
10. User Feedback and Indicators
Components: LEDs, 7-Segment Display
Purpose: Provide feedback to the user about the system's status.
Design:
LEDs connected to the bin full and obstacle detection outputs.
The 7-segment display shows the plastic count.
Full Circuit Diagram Design
This design involves the following key blocks:

FSM Block: Controls transitions between states.
Plastic Detection Block: Detects plastic and increments the counter.
7-Segment Display Block: Displays the count of collected plastic.
Bin Full Block: Monitors if the bin is full and halts the system.
Obstacle Detection Block: Pauses collection if an obstacle is detected.
Self-Diagnostic Block: Ensures the system is ready for operation.
Sequential Timing Block: Regulates collection timing.
Control Logic Block: Manages the overall system logic.

### Truth Table:

# Input and Output Specifications for Plastic Collection System

## Inputs:

- **Plastic_Detect (P)**: 
  - **Description**: Indicates if plastic is detected.
  - **Value**: 
    - `1` if plastic is detected
    - `0` otherwise

- **Obstacle_Detect (O)**: 
  - **Description**: Indicates if an obstacle is detected.
  - **Value**: 
    - `1` if an obstacle is detected
    - `0` otherwise

- **Bin_Full (BF)**: 
  - **Description**: Indicates if the bin is full.
  - **Value**: 
    - `1` if the bin is full
    - `0` otherwise

- **Self-diagnostic check (R)**: 
  - **Description**: Indicates if the system passes the self-diagnostic check.
  - **Value**: 
    - `1` if the system does self diagnosis.
    - `0` otherwise

- **Reset (RST)**: 
  - **Description**: Indicates if the reset button is pressed.
  - **Value**: 
    - `1` if the reset button is pressed
    - `0` otherwise

- **Bin_Empty (BE)**: 
  - **Description**: Indicates if the bin is emptied after being full.
  - **Value**: 
    - `1` if the bin has been emptied
    - `0` otherwise

## Outputs:

- **State (S)**: 
  - **Description**: Represents the system's current state.
  - **Possible Values**: 
    - `Idle`
    - `Collecting`
    - `Obstacle`
    - `Bin Full`

- **Plastic_Count_Display (PCD)**: 
  - **Description**: Current count of collected plastic items displayed on the 7-segment display.
  - **Value**: 
    - Shows the count of collected plastics (4-bit register).

- **Bin_Full_LED (BLED)**: 
  - **Description**: Indicates if the bin is full with the LED lit.
  - **Value**: 
    - `1` if the bin is full and LED is lit
    - `0` otherwise

- **Obstacle_LED (OLED)**: 
  - **Description**: Indicates if an obstacle is detected with the LED lit.
  - **Value**: 
    - `1` if the obstacle is detected and LED is lit
    - `0` otherwise

- **Collect_Mech_Active (CMA)**: 
  - **Description**: Indicates if the collection mechanism is active.
  - **Value**: 
    - `1` if the collection mechanism is active
    - `0` otherwise

# Truth Table for Plastic Collection System

| RST | P | O | BF | BE | R | S (State)       | PCD (Display) | BLED (Bin LED) | OLED (Obstacle LED) | CMA (Collect Active) |
|-----|---|---|---|----|---|-----------------|---------------|----------------|---------------------|----------------------|
| 1   | X | X | X | X  | X | **Reset**       | 0             | 0              | 0                   | 0                    |
| 0   | X | X | X | X  | 0 | **Idle**  | 0             | 0              | 0                   | 0                    |
| 0   | 0 | 0 | 0 | X  | 1 | **Idle**        | Current count | 0              | 0                   | 0                    |
| 0   | 1 | 0 | 0 | X  | 1 | **Collecting**  | Count + 1     | 0              | 0                   | 1                    |
| 0   | 0 | 1 | 0 | X  | 1 | **Obstacle**    | Current count | 0              | 1                   | 0                    |
| 0   | 1 | 1 | 0 | X  | 1 | **Obstacle**    | Current count | 0              | 1                   | 0                    |
| 0   | 0 | 0 | 1 | 0  | 1 | **Bin Full**    | Max Count     | 1              | 0                   | 0                    |
| 0   | 0 | 0 | 1 | 1  | 1 | **Idle (Reset)**| 0             | 0              | 0                   | 0                    |

## Explanation of Key Transitions:

1. **Reset (RST = 1):** The system resets everything (plastic count, LEDs, and mechanisms). After resetting, the state goes back to the **Idle** state.
   
2. **Diagnostic (R = 0):** If the system fails the self-diagnostic check, it prevents collection and the system remains in the **Idle** state.

3. **Idle (P = 0, O = 0, BF = 0):** In the **Idle** state, the system waits for plastic detection. The 7-segment display shows the current count, and the collection mechanism is inactive.

4. **Collecting (P = 1, O = 0, BF = 0):** When plastic is detected, the system transitions to the **Collecting** state. The collection mechanism becomes active, and the plastic count increases.

5. **Obstacle Detected (O = 1):** If an obstacle is detected, the system moves to the **Obstacle** state. The collection process is paused, the **Obstacle LED** turns on, and the system waits for the obstacle to be cleared.

6. **Bin Full (BF = 1):** If the plastic count reaches the bin's maximum capacity, the system enters the **Bin Full** state. The **Bin Full LED** lights up, and the collection process stops.

7. **Bin Emptied (BF = 1, BE = 1):** Once the bin is emptied, the system resets the plastic count to zero and returns to the **Idle** state, ready to begin collection again.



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
