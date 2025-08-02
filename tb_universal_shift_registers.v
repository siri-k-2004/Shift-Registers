module tb_shift_register_8bit;
    reg clk, rst, shift_left, shift_right, load;
    reg [7:0] parallel_in;
    reg serial_in;
    wire [7:0] q;
    wire serial_out;

    shift_register_8bit uut (
        .clk(clk), .rst(rst),
        .shift_left(shift_left),
        .shift_right(shift_right),
        .load(load),
        .parallel_in(parallel_in),
        .serial_in(serial_in),
        .q(q),
        .serial_out(serial_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1; shift_left = 0; shift_right = 0; load = 0; parallel_in = 8'b0; serial_in = 0;
        #10 rst = 0;

        // Load value
        #10 load = 1; parallel_in = 8'b10101010;
        #10 load = 0;

        // Shift right with serial_in = 1
        #10 shift_right = 1; serial_in = 1;
        #80 shift_right = 0;

        // Shift left with serial_in = 0
        #10 shift_left = 1; serial_in = 0;
        #80 shift_left = 0;

        $stop;
    end
endmodule

