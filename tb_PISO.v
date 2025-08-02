module tb_piso_8bit;
    reg clk, rst, load;
    reg [7:0] parallel_in;
    wire serial_out;

    piso_8bit uut (
        .clk(clk),
        .rst(rst),
        .load(load),
        .parallel_in(parallel_in),
        .serial_out(serial_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Test sequence
    initial begin
        rst = 1; load = 0; parallel_in = 8'b00000000;
        #10 rst = 0;

        // Load data into PISO
        #10 load = 1; parallel_in = 8'b11010110;
        #10 load = 0;

        // Observe serial output bit-by-bit
        repeat (8) #10;

        $stop;
    end
endmodule

