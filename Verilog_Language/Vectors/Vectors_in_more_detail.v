// HDLBits Problem: Vectors in more detail
// Link: https://hdlbits.01xz.net/wiki/vector1

`default_nettype none     // Disable implicit nets. Reduces some types of bugs.
module top_module(output wire [7:0] out_hi, output wire [7:0] out_lo, input wire [15:0] in);
    assign out_hi = in[15:8], out_lo = in[7:0];
endmodule
