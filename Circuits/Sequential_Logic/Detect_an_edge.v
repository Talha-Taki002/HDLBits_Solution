// HDLBits Problem: Detect an edge
// Link: https://hdlbits.01xz.net/wiki/edgedetect

module top_module (
    input clk,
    input [7:0] in,
    output [7:0] pedge
);
    wire [7:0] flag;
    
    always @(posedge clk) begin
        for(int i = 0; i < 8; ++i) begin
            if (in[i]) begin
                if (~flag[i]) begin
                    pedge[i] = 1;
                    flag[i] = 1;
                end
                else pedge[i] = 0;
            end
            else begin
                flag[i] = 0;
                pedge[i] = 0;
            end
        end
    end

endmodule
