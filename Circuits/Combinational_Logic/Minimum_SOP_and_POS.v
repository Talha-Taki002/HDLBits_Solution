// HDLBits Problem: Minimum SOP and POS
// Link: https://hdlbits.01xz.net/wiki/exams/ece241_2013_q2

module top_module(
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
); 

    assign out_sop = c & (d | (~a)&(~b));
    assign out_pos = c & ((~b) | d) & ((~a) | b) ;
	
endmodule