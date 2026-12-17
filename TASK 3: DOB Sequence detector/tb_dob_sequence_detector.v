
module tb_dob_sequence_detector;
    reg clk, rst, serial_in;
    wire detected;
    integer i;
    reg [8:0] dob;
    dob_sequence_detector #(
        .MONTH(4'd12),
        .DAY(5'd3)
    ) uut (
        .clk(clk),
        .rst(rst),
        .serial_in(serial_in),
        .detected(detected)
    );
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_dob_sequence_detector);
  end
    initial begin
        rst = 1;
        serial_in = 0;
        dob = {4'd12, 5'd3};
        #20;
        rst = 0;
        $display("Random bit generation started");
        // Generate 30 random bits
        for (i = 0; i < 30; i = i + 1) begin
            @(negedge clk);
            serial_in = $random;
            @(posedge clk);
            #1;
            if (detected)
                $display("DOB detected during random input");
        end

        $display("Sending DOB sequence: %b", dob);
        for (i = 8; i >= 0; i = i - 1) begin
            @(negedge clk);
            serial_in = dob[i];
            @(posedge clk);
            #1;
            if (detected)
                $display("SUCCESS: DOB DETECTED!");
        end
        #20;
        $display("Simulation completed");
        $finish;
    end
endmodule
