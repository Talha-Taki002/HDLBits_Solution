// HDLBits Problem: Mux and DFF
// Link: https://hdlbits.01xz.net/wiki/exams/2014_q4a

module top_module (
    input clk,
    input w, R, E, L,
    output Q
);
    
    always @(posedge clk) begin
        if (L) Q <= R;
        else if (E & ~L) Q <= w;
    end

endmodule
