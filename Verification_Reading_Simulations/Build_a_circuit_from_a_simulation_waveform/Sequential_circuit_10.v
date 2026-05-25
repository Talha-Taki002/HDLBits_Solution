// HDLBits Problem: Sequential circuit 10
// Link: https://hdlbits.01xz.net/wiki/sim/circuit10

module top_module (
    input clk,
    input a,
    input b,
    output q,
    output state  );
    
    always @(posedge clk) begin
    	if (a == b) state <= a;
    	else state <= state;
    end
    
	assign q = a == b ? state : ~state;

endmodule
