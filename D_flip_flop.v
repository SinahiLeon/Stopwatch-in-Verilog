module D_flip_flop(
    input wire D,       // Data input
    input wire clk,     // Clock signal
    input wire reset,   // Active-high reset
    output reg Q        // Output
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            Q <= 0;      // Output = 0 when reset is high
        else
            Q <= D;      // Store D on rising clock edge
    end
endmodule
