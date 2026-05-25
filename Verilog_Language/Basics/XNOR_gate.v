// HDLBits Problem: XNOR gate
// Link: https://hdlbits.01xz.net/wiki/xnorgate

module top_module(input a, b, output out);
    assign out = ~ (a ^ b);
endmodule
