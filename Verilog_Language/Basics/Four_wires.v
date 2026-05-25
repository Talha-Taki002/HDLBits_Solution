// HDLBits Problem: Four wires
// Link: https://hdlbits.01xz.net/wiki/wire4

module top_module(output w,x,y,z, input a,b,c );
	assign w = a, x = b, y = b, z = c;
endmodule
