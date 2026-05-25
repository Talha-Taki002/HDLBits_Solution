// HDLBits Problem: 7458 chip
// Link: https://hdlbits.01xz.net/wiki/7458

`default_nettype none
module top_module (output wire p1y, p2y,
                  input wire p1a, p1b, p1c, p1d, p1e, p1f, p2a, p2b, p2c, p2d);
    assign p2y = (p2a & p2b) | (p2c & p2d), p1y = (p1a & p1c & p1b) | (p1e & p1d & p1f);
endmodule
