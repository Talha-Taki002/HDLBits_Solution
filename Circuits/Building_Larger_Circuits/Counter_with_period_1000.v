// HDLBits Problem: Counter with period 1000
// Link: https://hdlbits.01xz.net/wiki/exams/review2015_count1k

module top_module (
    input clk,
    input reset,
    output [9:0] q);
    
    always @(posedge clk) begin
        if (reset || q == 999) q <= 0;
        else q <= q + 1;
    end

endmodule
