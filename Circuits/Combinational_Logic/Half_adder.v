// HDLBits Problem: Half adder
// Link: https://hdlbits.01xz.net/wiki/hadd

module top_module( 
    input a, b,
    output cout, sum );
    
    assign cout = a & b;
    assign sum = a ^ b;

endmodule
