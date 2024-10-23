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

<details>
  <summary>Detail</summary>

# Plastic Collection System

The Plastic Collection System automates the collection of plastic items while addressing challenges like obstacle detection, bin capacity monitoring, and self-diagnostics. Below is a brief overview of the system's functionality:

## System Overview

1. **Initialization**: The system starts in an idle state, and an external reset button initializes all counters and states.

2. **Plastic Detection**: Constantly monitors for plastic items using a sensor. On detection, if self-diagnostics pass, the system transitions to the COLLECTING state, activating the collection mechanism and incrementing the plastic count.

3. **Plastic Count Display**: A 4-bit register tracks collected plastics, displayed on a 7-segment display for user visibility.

4. **Bin Full Detection**: Continuously checks if the bin is full by comparing the count with its capacity. When full, the system transitions to the BIN FULL state, halting collection and lighting the Bin Full LED.

5. **Obstacle Handling**: Monitors for obstacles. If detected, the system pauses collection, transitions to the OBSTACLE state, and lights the Obstacle LED. Returns to IDLE after the obstacle is cleared.

6. **Self-Diagnostics**: Ensures functionality by checking for plastic detection, obstacles, and bin status. The system_ready signal determines if the system can operate.

7. **Finite State Machine (FSM)**: Controls states (IDLE, COLLECTING, OBSTACLE, BIN FULL) based on conditions, ensuring smooth operation.

8. **Sequential Timing**: Regulates collection duration and stops the mechanism after a predefined time or due to external events.

9. **Collection Control Logic**: Manages the collection mechanism's activation based on obstacle detection, bin status, and system readiness.

10. **User Feedback**: LED indicators show system status:
    - **System Ready**: Indicates successful diagnostics.
    - **Collection Active**: Indicates collection feasibility.
    - **Bin Full**: Lights up when the bin is full.
    - **Time Over**: Lights up when an alloted time is over.
    - **7-Segment Display**: Shows the current plastic count.
</details>

### DESIGN:
<details>
  <summary>Detail</summary>

### 1. System Initialization
- **Components:** External Reset Button, Flip-Flop
- **Purpose:** Resets counters and FSM to an idle state at startup.

### 2. Plastic Detection and Collection
- **Components:** Plastic Sensor, AND Gate, Flip-Flops (FSM), Counter
- **Purpose:** Detects plastic and transitions from IDLE to COLLECTING state.

### 3. Plastic Count and Display
- **Components:** 4-bit Counter, 7-Segment Decoder
- **Purpose:** Tracks and displays the plastic count using an active-low 7-segment display.

### 4. Bin Full Detection
- **Components:** Comparator, LED Indicator
- **Purpose:** Compares plastic count against a maximum value to signal when the bin is full.

### 5. Obstacle Detection and Handling
- **Components:** Obstacle Sensor, Flip-Flops (FSM)
- **Purpose:** Detects obstacles and transitions FSM to OBSTACLE state, pausing collection.

### 6. Self-Diagnostic Check
- **Components:** AND/OR Gates
- **Purpose:** Ensures system readiness by combining signals from various sensors.

### 7. FSM Control
- **Components:** FSM, Flip-Flops
- **Purpose:** Manages state transitions based on sensor inputs (plastic detected, bin full, obstacles).

### 8. Sequential Timing Circuit
- **Components:** Timer, Flip-Flop
- **Purpose:** Activates collection for a defined period before transitioning back to IDLE.

### 9. Collection Control Logic
- **Components:** AND/OR Gates, Flip-Flops
- **Purpose:** Activates the collection mechanism based on readiness, obstacles, and bin status.

### 10. User Feedback and Indicators
- **Components:** LEDs, 7-Segment Display
- **Purpose:** Provides real-time feedback on system status (bin full, obstacles, plastic count).

## Conclusion
This system is designed to efficiently collect plastic items while ensuring operational reliability through comprehensive monitoring and control mechanisms.

---
</details>

### Truth Table:
<details>
  <summary>Detail</summary>


# Input and Output Specifications

## Inputs
- **Plastic_Detect (P)**: `1` if plastic detected, `0` otherwise.
- **Obstacle_Detect (O)**: `1` if obstacle detected, `0` otherwise.
- **Bin_Full (BF)**: `1` if bin is full, `0` otherwise.
- **Self-Diagnostic Check (R)**: `1` if system passes self-diagnosis, `0` otherwise.
- **Reset (RST)**: `1` if reset button pressed, `0` otherwise.
- **Bin_Empty (BE)**: `1` if bin has been emptied, `0` otherwise.

## Outputs
- **State (S)**: Current system state (`Idle`, `Collecting`, `Obstacle`, `Bin Full`).
- **Plastic_Count_Display (PCD)**: Current count of collected plastics (4-bit).
- **Bin_Full_LED (BLED)**: `1` if bin full (LED lit), `0` otherwise.
- **Obstacle_LED (OLED)**: `1` if obstacle detected (LED lit), `0` otherwise.
- **Collect_Mech_Active (CMA)**: `1` if collection mechanism active, `0` otherwise.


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

### Flowchart
<details>
  <summary>Detail</summary>
	 <img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/flowchart.jpg">
</details>

### State Diagram
<details>
  <summary>Detail</summary>
	 <img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/state%20diagram%20FSM%20.jpg">
</details>
	
</details>

<!-- Fifth Section -->
## Logisim Circuit Diagram
<details>
  <summary>Detail</summary>

  # Plastic Collection System

This project implements a digital Finite State Machine (FSM) for a Plastic Collection System that detects, collects, and counts plastics. It uses combinational and sequential circuits to manage the collection process and handles obstacle detection and bin status.

| State of FSM | q2 | q1 | q0 |
|--------------|----|----|----|
| IDLE         |  0 |  0 |  0 |
| Collecting   |  0 |  0 |  1 |
| Obstacle     |  0 |  1 |  0 |
| Bin Full     |  0 |  1 |  1 |

## Instructions

1. **Reset Circuit**: Click the reset button to initialize the system.
2. **Plastic Detected**: If plastic is detected, turn on the 'plastic detected' switch and apply a clock pulse:
   - Apply the clock pulse once to show collection state.
   - Apply it twice to increase the plastic count.
3. **Obstacle Handling**: If an obstacle is detected, turn on the 'obstacle detected' switch.
4. **Active Collection LED**: The 'active collection' LED lights up for every plastic collected.
5. **Bin Full LED**: The 'bin full' LED lights up when the bin is full.
6. **Clock Application**: Apply the clock twice the number of time seted. After that, use the reset button to restart the system.
7. **Plastic Count**: The plastic count is displayed on the 7-segment display and indicates the number of plastics collected.

# Main circuit

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/S1-T6_logisim.jpg">
 
# FSM Control Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/fsm%20control.png">

# Sequential Timing Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/sequential%20timing%20circuit.png">

# Plastic Counter Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/counter%20logic.png">

# Self-Diagnostic Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/self%20diagnostic%20logic.png">

# Bin Full detection Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/bin%20full%20detection%20logic.png">

# Collection Active Module

<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/collection%20active%20logic.png">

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
            default: decoded_plastic_count = 10;    // Bin Full 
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

# Output for some testcases


<img src="https://github.com/preranp/Plastic-Waste-Detection-and-Collection-Machine-S1-T6/blob/main/Snapshots/verilog%20output.png">



 </details>

 ## References
 <details>
  <summary>Detail</summary>

  1. Digital Design (3rd Ed) Morris Mano.pdf

     https://ia800607.us.archive.org/3/items/DigitalLogicAndComputerDesignByM.MorrisMano2ndEdition/Digital%20Logic%20And%20Computer%20Design%20By%20M.%20Morris%20Mano%20%282nd%20Edition%29.pdf

  2 . https://www.ijert.org/design-and-development-of-an-affordable-ocean-waste-collecting-robot

  3.https://msaeng.journals.ekb.eg/article_291921_6243c0e60054f2220e61704c327b78a1.pdf




 

</details>
