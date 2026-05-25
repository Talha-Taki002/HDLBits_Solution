// HDLBits Problem: NOR gate
// Link: https://hdlbits.01xz.net/wiki/norgate

module top_module(output out, input a, b);
    assign out = ~ (a | b);
endmodule