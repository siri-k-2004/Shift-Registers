
module tb_sipo_8bit;
    reg clk, rst, serial_in;
    wire [7:0] parallel_out;

    sipo_8bit uut (
        .clk(clk),
        .rst(rst),
        .serial_in(serial_in),
        .parallel_out(parallel_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Serial input stimulus
    reg [7:0] serial_data;
    integer i;

    initial begin
        rst = 1;
        serial_data = 8'b10110011;
        serial_in = 0;
        #10 rst = 0;

        // Shift in serial data bit-by-bit
        for (i = 7; i >= 0; i = i - 1) begin
            serial_in = serial_data[i];
            #10;
        end

        $stop;
    end
endmodule
