module simple_divider(
	input wire clk,
	output reg slw_clk
);
reg dividing_num;
always @(posedge clk) begin
	if(dividing_num == 1) begin
		dividing_num <= 0; //reset the count
		slw_clk <= ∼slw_clk; //flip the clock
	end
	else begin
		dividing_num <= dividing_num + 1;
	end
end
endmodule