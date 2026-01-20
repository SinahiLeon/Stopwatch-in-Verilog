module clock_divider_50Mhz_to_1Hz(
    input wire clk50,
    output reg clk1
);

    reg [25:0] count = 0;   // 26 bits is safer for 50M

    always @(posedge clk50) begin
        // Divide 50 MHz down to 1 Hz:
        // 50,000,000 cycles per second
        // We toggle every 25,000,000 cycles
        if (count == 25000000 - 1) begin
            count <= 0;
            clk1 <= ~clk1;
        end
        else begin
            count <= count + 1;
        end
    end
endmodule
