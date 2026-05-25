// HDLBits Problem: Sequential circuit 7
// Link: https://hdlbits.01xz.net/wiki/sim/circuit7

module top_module (
    input clk,
    input a,
    output q );
    
    always @ (posedge clk) begin
        if (a) q <= 0;
        else q <= 1;
    end

endmodule
