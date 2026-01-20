`timescale 1ns / 1ps

module stopwatch_tb;

    // Testbench signals
    reg CLK50;
    reg KEY0_START;   // active low
    reg KEY1_STOP;    // active low
    reg SW0_RESET;    // active high
    wire [6:0] HEX0;  // seven-segment output

    // DUT = Device Under Test
    stopwatch_top dut(
        .CLK50(CLK50),
        .KEY0_START(KEY0_START),
        .KEY1_STOP(KEY1_STOP),
        .SW0_RESET(SW0_RESET),
        .HEX0(HEX0)
    );

    /////////////////////////////////////////////
    // 50 MHz clock generator (20 ns period)
    /////////////////////////////////////////////
    initial begin
        CLK50 = 0;
        forever #10 CLK50 = ~CLK50;
    end

    /////////////////////////////////////////////
    // Stimulus block
    /////////////////////////////////////////////
    initial begin
        // Initial state
        KEY0_START = 1;   
        KEY1_STOP  = 1;
        SW0_RESET  = 1;

        // Allow reset to propagate
        #200;
        SW0_RESET = 0;

        // =======================================
        // TEST 1: START the stopwatch
        // =======================================
        #200;
        KEY0_START = 0;   // press start
        #200;
        KEY0_START = 1;   // release

        // Let it count multiple digits
        repeat (25) begin
            #100000;
            $display("COUNTING  Time=%0t  HEX0=%b", $time, HEX0);
        end

        // =======================================
        // TEST 2: STOP the stopwatch
        // =======================================
        KEY1_STOP = 0;    // press stop
        #200;
        KEY1_STOP = 1;

        repeat (10) begin
            #100000;
            $display("STOPPED   Time=%0t  HEX0=%b", $time, HEX0);
        end

        // =======================================
        // TEST 3: RESUME the stopwatch
        // =======================================
        KEY0_START = 0;
        #200;
        KEY0_START = 1;

        repeat (10) begin
            #100000;
            $display("RESUME    Time=%0t  HEX0=%b", $time, HEX0);
        end

        // =======================================
        // TEST 4: RESET
        // =======================================
        SW0_RESET = 1;
        #200;
        SW0_RESET = 0;

        #100000;
        $display("RESET     Time=%0t  HEX0=%b", $time, HEX0);

        // Finish Simulation
        #100000;
        $stop;
    end

endmodule
