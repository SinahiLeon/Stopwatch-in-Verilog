module simple_counter (
    input wire clk,          // Clock input
    input wire [1:0] num_in, // Input from wrapper module
    output reg [1:0] num_out // Output to wrapper module
);
    always @(posedge clk) begin
        num_out <= num_in + 1; // Increment value on each rising clock edge
    end
endmodule
