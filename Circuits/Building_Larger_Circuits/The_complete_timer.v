// HDLBits Problem: The complete timer
// Link: https://hdlbits.01xz.net/wiki/exams/review2015_fancytimer

module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack );
    
    localparam [3:0] IDLE = 0,
                     S1 = 1,
                     S11 = 2,
                     S110 = 3,
                     S1101 = 4,
                     SH1 = 5,
                     SH2 = 6,
                     SH3 = 7,
                     COUNT = 8,
                     DONE = 9;
    
    reg [3:0] state, next;
    reg [9:0] cnt;

    always @(*) begin
        case (state)
            IDLE : next = data ? S1 : IDLE;
            S1 : next = data ? S11 : IDLE;
            S11 : next = ~data ? S110 : S11;
            S110 : next = data ? S1101 : IDLE;
            S1101 : next = SH1;
            SH1 : next = SH2;
            SH2 : next = SH3;
            SH3 : next = COUNT;
            COUNT : next = (count == 0 & cnt == 999) ? DONE : COUNT;
            DONE : next = ack ? IDLE : DONE;

            default : next = IDLE;
        endcase
    end

    always @(posedge clk) begin
        if (reset) state <= IDLE;
        else state <= next;
    end

    always @(posedge clk) begin
        case (state)
            S1101 : count[3] <= data;
            SH1 : count[2] <= data;
            SH2 : count[1] <= data;
            SH3 : count[0] <= data;
            COUNT : begin
                if (count >= 0) begin
                    if (cnt < 999) cnt <= cnt + 1'b1;
                    else begin
                        count <= count - 1'b1;
                        cnt <= 0;
                    end
                end
            end
            default : cnt <= 0;
        endcase
    end

    assign counting = state == COUNT;
    assign done = state == DONE;
    

endmodule