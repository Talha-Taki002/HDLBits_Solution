// HDLBits Problem: Declaring wires
// Link: https://hdlbits.01xz.net/wiki/wire_decl

`default_nettype none
module top_module(output wire out, out_n, input wire a, b, c, d); 
    assign out_n = ~out;
    assign out = (a & b) | (c & d);
endmodule
