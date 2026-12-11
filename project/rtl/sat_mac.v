module sat_mac (
    input  wire               clk,
    input  wire               rst,
    input  wire               valid_i,
    input  wire signed [11:0] a_i,
    input  wire signed [11:0] b_i,
    output reg                valid_o,
    output reg  signed [23:0] acc_o
);
    reg                 product_valid;
    reg signed [23:0]   product_q;
    wire signed [24:0]  sum_ext;
    assign sum_ext = {acc_o[23], acc_o} + {product_q[23], product_q};

    always @(posedge clk) begin
        if (rst) begin
            product_q     <= 24'sd0;
            product_valid <= 1'b0;
            valid_o       <= 1'b0;
            acc_o         <= 24'sd0;
        end else begin
            product_valid <= valid_i;
            if (valid_i)
                product_q <= a_i * b_i;
            valid_o <= product_valid;
            if (product_valid) begin
                if (sum_ext[24:23] == 2'b01)
                    acc_o <= 24'sh7fffff;
                else if (sum_ext[24:23] == 2'b10)
                    acc_o <= 24'sh800000;
                else
                    acc_o <= sum_ext[23:0];
            end
        end
    end
endmodule
