// HDLBits Problem: Sequential circuit 8
// Link: https://hdlbits.01xz.net/wiki/sim/circuit8

module top_module (
    input clock,
    input a,
    output p,
    output q );
    
    assign p = clock? a : p;
    always @(negedge clock) begin
        q <= a;
    end

endmodule
