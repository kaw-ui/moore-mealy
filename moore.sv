module moore (
    input clk, rst, w, 
    output z);

reg [2:0] state, next_state;

    localparam S0 = 3'd0;
    localparam S1 = 3'd1;
    localparam S2 = 3'd2;
    localparam S3 = 3'd3;
    localparam S4 = 3'd4;

    always @(posedge clk or posedge rst)
    begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    always @(*)
    begin
        case (state)
            S0:
                if (w)
                    next_state = S1;
                else
                    next_state = S0;

            S1:
                if (w)
                    next_state = S1;
                else
                    next_state = S2;

            S2:
                if (w)
                    next_state = S1;
                else
                    next_state = S3;

            S3:
                if (w)
                    next_state = S4;
                else
                    next_state = S0;

            S4:
                if (w)
                    next_state = S1;
                else
                    next_state = S2;

            default:
                next_state = S0;
        endcase
    end

    assign z = (state == S4);

endmodule