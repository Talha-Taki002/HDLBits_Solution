// HDLBits Problem: Combinational for-loop: 255-bit population count
// Link: https://hdlbits.01xz.net/wiki/popcount255

module top_module( 
    input [254:0] in,
    output [7:0] out );
    
    integer i;
    always @(*) begin
        out = 0;
        for (i = 0; i < 255; i = i + 1) begin
            out = out + in[i];
        end
    end
    

endmodule
