// HDLBits Problem: Connecting ports by position
// Link: https://hdlbits.01xz.net/wiki/module_pos

module top_module ( 
    input a, 
    input b, 
    input c,
    input d,
    output out1,
    output out2
);
    
    mod_a mod(out1, out2, a, b, c, d);

endmodule
