// HDLBits Problem: Modules
// Link: https://hdlbits.01xz.net/wiki/module

module top_module ( input a, input b, output out );
    mod_a mod(.out(out),.in1(a), .in2(b));

endmodule
