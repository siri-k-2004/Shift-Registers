module shift_register_8bit (
    input clk,
    input rst,
    input shift_left,
    input shift_right,
    input load,
    input [7:0] parallel_in,
    input serial_in,
    output reg [7:0] q,
    output serial_out
);
    assign serial_out = shift_right ? q[0] : q[7];

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 8'b00000000;
        else if (load)
            q <= parallel_in;
        else if (shift_left)
            q <= {q[6:0], serial_in};
        else if (shift_right)
            q <= {serial_in, q[7:1]};
    end
endmodule

