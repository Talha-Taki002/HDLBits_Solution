// HDLBits Problem: Vector reversal 1
// Link: https://hdlbits.01xz.net/wiki/vectorr

module top_module( 
    input [7:0] in,
    output [7:0] out
);	
	genvar i;
    generate
        for(i = 0; i < 8; ++i) begin : reverse_ord
            assign out[i] = in[7-i];
        end
    endgenerate

endmodule
