`timescale 1ns/1ps
module tb_async_fifo;

    reg clkA = 0;
    reg clkB = 0;
    reg reset = 1;
	reg pause_read = 0;
    //Case 1: clkA = 100 MHz, clkB = 100 MHz
    always #5 clkA = ~clkA;
    always #5 clkB = ~clkB;
    //Case 2: clkA = 100 MHz, clkB = 75 MHz
    //always #5 clkA = ~clkA;
    //always #6.666667 clkB= ~clkB;
    //Case 3: clkA = 75 MHz, clkB = 100 MHz
	//always #6.666667 clkA= ~clkA;
    //always #5 clkB= ~clkB;

    wire validA;
    wire validB;
    wire ready;
    wire [7:0] dataA;
    wire [7:0] dataB;
    wire fifo_full;
    wire fifo_empty;
    wire write_en;
    wire read_en;
    wire write_state;
    wire read_state;
    wire [8:0] write_total;
    wire [8:0] read_total;
    reg [7:0] expected_write;
    reg [7:0] expected_read;
    integer errors;

    fifo_controller DUT (
        .clkA(clkA),
        .clkB(clkB),
        .reset(reset),
	.pause_read(pause_read),
        .validA(validA),
        .validB(validB),
        .ready(ready),
        .dataA(dataA),
        .dataB(dataB),
        .fifo_full(fifo_full),
        .fifo_empty(fifo_empty),
        .write_en(write_en),
        .read_en(read_en),
        .write_state(write_state),
        .read_state(read_state),
        .write_total(write_total),
        .read_total(read_total)
    );
    initial begin
        $dumpfile("fifo_waveform.vcd");
        $dumpvars(0, tb_async_fifo);

        expected_write = 0;
        expected_read = 0;
        errors = 0;
        reset = 1;
    #20;
    reset = 0;  // Release reset
    $display("RESET RELEASED");
    #1;
        $display("");
        $display("INITIAL SIGNAL CHECK");
        $display("dataA       = %h", dataA);
        $display("dataB       = %h", dataB);
        $display("fifo_empty  = %b", fifo_empty);
        $display("fifo_full   = %b", fifo_full);
        $display("validA      = %b", validA);
        $display("ready       = %b", ready);
        $display("write_total = %d", write_total);
        $display("read_total  = %d", read_total);

        // Check initial values
        if (dataA !== 8'h00) begin
            $display("ERROR: dataA initialization");
            errors = errors + 1;
        end
        if (fifo_empty !== 1'b1) begin
            $display("ERROR: fifo_empty initialization");
            errors = errors + 1;
        end
        if (fifo_full !== 1'b0) begin
            $display("ERROR: fifo_full initialization");
            errors = errors + 1;
        end
        if (validA !== 1'b1) begin
            $display("ERROR: validA initialization");
            errors = errors + 1;
        end
        if (ready !== 1'b0) begin
            $display("ERROR: ready initialization");
            errors = errors + 1;
        end
        if (write_total !== 0) begin
            $display("ERROR: write_total initialization");
            errors = errors + 1;
        end
        if (read_total !== 0) begin
            $display("ERROR: read_total initialization");
            errors = errors + 1;
        end
        wait(read_total == 9'd256);
        #20;
        $display("");
        $display("FINAL RESULTS");
        $display("TOTAL WRITES = %0d", write_total);
        $display("TOTAL READS  = %0d", read_total);
        $display("TOTAL ERRORS = %0d", errors);
        if ((write_total == 256) &&
            (read_total == 256) &&
            (errors == 0) &&
            (fifo_empty === 1'b1) &&
            (fifo_full === 1'b0)) begin
            $display("***** ALL TESTS PASSED *****");
        end
        else begin
            $display("***** TEST FAILED *****");
        end
        $finish;
    end

    // WRITE DATA VERIFICATION
    always @(posedge clkA) begin
        if (reset === 1'b0 && write_en === 1'b1) begin
            if (dataA !== expected_write) begin
                $display(
                    "WRITE ERROR: Expected=%h Actual=%h",
                    expected_write, dataA
                );
                errors = errors + 1;
            end
            if (expected_write == 8'd3)
                expected_write = 8'd0;
            else
                expected_write = expected_write + 1'b1;
        end
    end

    // READ DATA VERIFICATION
    always @(posedge clkB) begin
        if (reset === 1'b0 && read_en === 1'b1) begin
            if (dataB !== expected_read) begin
                $display(
                    "READ ERROR: Expected=%h Actual=%h",
                    expected_read, dataB
                );
                errors = errors + 1;
            end
            if (expected_read == 8'd3)
                expected_read = 8'd0;
            else
                expected_read = expected_read + 1'b1;
        end
    end
  always @(posedge clkA) begin
    if (!reset && write_en && fifo_full) begin
        $display("ERROR: Write attempted when FIFO FULL");
        errors = errors + 1;
    end
end
always @(posedge clkB) begin
    if (!reset && read_en && fifo_empty) begin
        $display("ERROR: Read attempted when FIFO EMPTY");
        errors = errors + 1;
    end
end
 
initial begin
    $display("");
    $display("FIFO FULL CONDITION TEST");
    pause_read = 1;
    wait (fifo_full === 1'b1);
    #1;
    $display("FIFO FULL = %b", fifo_full);
    $display("WRITE TOTAL = %0d", write_total);
end

    initial begin
        #100000;
        if (read_total != 9'd256) begin
            $display("SIMULATION TIMEOUT");
            $display("WRITES = %d", write_total);
            $display("READS  = %d", read_total);
            $finish;
        end
    end
endmodule
