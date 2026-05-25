// HDLBits Problem: D flip-flop
// Link: https://hdlbits.01xz.net/wiki/dff

module top_module (
    input clk,
    input d,
    output reg q );
    
    always @(posedge clk) begin
        q <= d;
    end
    
    

endmodule
