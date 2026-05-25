// HDLBits Problem: Create circuit from truth table
// Link: https://hdlbits.01xz.net/wiki/exams/ece241_2013_q7

module top_module (
    input clk,
    input j,
    input k,
    output Q); 
    
    always @(posedge clk) begin
        if (j == 0 && k == 1) Q <= 0;
        else if (j == 1 && k == 0) Q <= 1;
        else if (j && k) Q <= ~Q;
    end

endmodule
