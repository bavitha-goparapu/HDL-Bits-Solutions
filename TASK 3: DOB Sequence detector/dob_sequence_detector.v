module dob_sequence_detector #(
    parameter [3:0] MONTH = 4'd12,
    parameter [4:0] DAY = 5'd3
)
(
    input clk,
    input rst,
    input serial_in,
    output reg detected
);
    reg [8:0] shift_reg;
    wire [8:0] DOB_SEQUENCE;
    assign DOB_SEQUENCE = {MONTH, DAY};
    always @(posedge clk) begin
        if (rst) begin
            shift_reg <= 9'b000000000;
            detected <= 1'b0;
        end
        else begin
            shift_reg <= {shift_reg[7:0], serial_in};

            if ({shift_reg[7:0], serial_in} == DOB_SEQUENCE)
                detected <= 1'b1;
            else
                detected <= 1'b0;
        end
    end
endmodule
