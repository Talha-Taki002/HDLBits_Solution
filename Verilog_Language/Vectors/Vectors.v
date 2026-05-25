// HDLBits Problem: Vectors
// Link: https://hdlbits.01xz.net/wiki/vector0

module top_module(output wire [2:0] outv, o0, o1, o2, input wire [2:0] vec);
    assign outv = vec, o0 = vec[0], o1 = vec[1], o2 = vec[2];
endmodule
