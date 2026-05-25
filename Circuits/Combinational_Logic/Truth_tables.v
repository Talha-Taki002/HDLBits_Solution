// HDLBits Problem: Truth tables
// Link: https://hdlbits.01xz.net/wiki/truthtable1

module top_module( 
    input x3,
    input x2,
    input x1,  // three inputs
    output f   // one output
);
    
    assign f = ~x3&x2 | x3&x1;

endmodule
