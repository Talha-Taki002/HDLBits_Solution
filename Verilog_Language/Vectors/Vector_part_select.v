// HDLBits Problem: Vector part select
// Link: https://hdlbits.01xz.net/wiki/vector2

module top_module(output [31:0] out, input [31:0] in);
    assign out[7:0] = in[31:24], out[15:8] = in[23:16], out[23:16] = in[15:8], out[31:24] = in[7:0];
endmodule
