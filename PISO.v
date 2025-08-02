module piso_8bit (
    input clk,
    input rst,
    input load,
    input [7:0] parallel_in,
    output reg serial_out
);
    reg [7:0] temp;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            temp <= 8'b0;
            serial_out <= 1'b0;
        end else if (load)
            temp <= parallel_in;
        else begin
            serial_out <= temp[7];
            temp <= temp << 1;
        end
    end
endmodule

