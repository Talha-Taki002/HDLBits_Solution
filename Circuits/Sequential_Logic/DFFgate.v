// HDLBits Problem: DFF+gate
// Link: https://hdlbits.01xz.net/wiki/exams/m2014_q4d

module top_module (
    input clk,
    input in, 
    output out);
    
    always @(posedge clk) begin
        out <= out ^ in;
    end

endmodule
