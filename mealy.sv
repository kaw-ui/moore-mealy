module mealy (
    input clk, rst, w, 
    output z);

    reg [1:0] state, next_state;

    localparam S0 = 2'd0;
    localparam S1 = 2'd1;
    localparam S2 = 2'd2;
    localparam S3 = 2'd3;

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
                    next_state = S1;
                else
                    next_state = S0;

            default:
                next_state = S0;
        endcase
    end

    assign z = (state == S3) & w;

endmodule