# Stopwatch-in-Verilog
Designed and implemented a stopwatch circuit on the FPGA board. The purpose of this lab is to introduce sequential logic - which is when a circuit remembers past input. 

A counter is a sequential digital circuit that increases/decreases its stored numerical value depending on some triggering event (in this case, a clock signal). 
The circuit is made up of flip flops (for storing the current state), combinational logic (determining the next state), and control inputs ( like reset, enable, load). 

When the reset signal is high, the output is cleared to 0 regardless of the clock. The reset allows the circuit to be initialized to the first state. 
The D flip flop is what lets us store and hold a value until the next  lcok edge. 

A clock divider accepts the input of a faster clock and in order to slow it down, the divider counts how many pulses go by before toggling an output signal. 
