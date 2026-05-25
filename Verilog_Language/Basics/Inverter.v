// HDLBits Problem: Inverter
// Link: https://hdlbits.01xz.net/wiki/notgate

module top_module(output wire out, input wire in);
	assign out = ~in;
endmodule
