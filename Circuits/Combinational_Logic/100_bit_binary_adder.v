// HDLBits Problem: 100-bit binary adder
// Link: https://hdlbits.01xz.net/wiki/adder100

module top_module( 
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );
    
    assign {cout, sum} = a + b + ((cin)? 1'b1:1'b0);
    
    

endmodule
