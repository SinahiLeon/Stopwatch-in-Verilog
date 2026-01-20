module stopwatch_top(
    input wire CLK50,         // 50 MHz clock 
    input wire KEY0_START,    // Start/Resume button (active low)
    input wire KEY1_STOP,     // Stop button (active low)
    input wire SW0_RESET,     // Reset switch (active high)
    output wire [6:0] HEX0    // 7-segment display output (active low)
);

    // ============================================
    // 1) 50 MHz → 1 Hz clock divider
    // ============================================
    wire clk_1hz;

    clock_divider_50Mhz_to_1Hz divider(
        .clk50(CLK50),
        .clk1(clk_1hz)
    );

    // ============================================
    // 2) Start/Stop control
    // ============================================
    reg running;

    always @(posedge CLK50 or posedge SW0_RESET) begin
        if (SW0_RESET)
            running <= 0;       // reset stops the stopwatch
        else begin
            if (!KEY0_START)
                running <= 1;   // start/resume
            else if (!KEY1_STOP)
                running <= 0;   // stop
        end
    end

    // ============================================
    // 3) BCD counter
    // ============================================
    wire [3:0] digit;

    bcd_counter_0_9 counter(
        .clk(clk_1hz),
        .reset(SW0_RESET),
        .enable(running),
        .q(digit)
    );

    // ============================================
    // 4) Seven-seg conversion
    // ============================================
    wire [6:0] segs;

    bcd_to_sev_seg display(
        .bcd(digit),
        .seven_seg(segs)
    );

    assign HEX0 = segs;

endmodule
