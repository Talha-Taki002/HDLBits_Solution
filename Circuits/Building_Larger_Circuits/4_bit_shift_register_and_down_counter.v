// HDLBits Problem: 4-bit shift register and down counter
// Link: https://hdlbits.01xz.net/wiki/exams/review2015_shiftcount

module top_module (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output [3:0] q);
    
    always @(posedge clk) begin
        if (shift_ena) q <= {q[2:0], data};
        else if (count_ena) q <= q - 1'b1;
    end

endmodule
