// HDLBits Problem: Q5a: Serial two's complementer (Moore FSM)
// Link: https://hdlbits.01xz.net/wiki/exams/ece241_2014_q5a

module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
    localparam A = 2'b00, // Not seen a '1' yet (Output: 0)
               B = 2'b01, // Seen first '1' OR inverting a '0' (Output: 1)
               C = 2'b10; // Inverting a '1' (Output: 0)
               
    reg [1:0] state, next_state;

    always @(*) begin
        case (state)
            A: next_state = x ? B : A;
            B: next_state = x ? C : B;
            C: next_state = x ? C : B;
            default: next_state = A;
        endcase
    end

    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= A;
        end else begin
            state <= next_state;
        end
    end

    assign z = (state == B);

endmodule
