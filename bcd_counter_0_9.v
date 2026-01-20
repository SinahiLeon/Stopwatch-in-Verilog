module bcd_counter_0_9(
    input wire clk,        // 1 Hz clock input
    input wire reset,      // Reset back to 0 (active high)
    input wire enable,     // Count when high, hold when low
    output reg [3:0] q     // 4-bit BCD output (0–9)
);

    // always updates on a clock edge or reset.
    always @(posedge clk or posedge reset) begin

        // If reset switch is turned on, force the value to 0
        if (reset)
            q = 0;

        else begin
            // enable tells the counter whether it should increment or stay still
            case (enable)

                1: begin
                    // If we reached 9, loop back to 0
                    if (q == 9)
                        q = 0;
                    else
                        q = q + 1;   // Otherwise just go to the next number
                end

                default:
                    q = q;           // if enable = 0 , we hold the current value
            endcase
        end
    end

endmodule
