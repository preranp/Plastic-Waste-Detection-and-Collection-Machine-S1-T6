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
