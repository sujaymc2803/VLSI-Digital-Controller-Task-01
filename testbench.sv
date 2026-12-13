module testbench;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;
wire output_y;

integer i;

digital_controller dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, testbench);

    // Apply reset before testing the 16 input combinations.
    reset = 1'b1;
    enable = 1'b0;
    input_a = 1'b0;
    input_b = 1'b0;
    @(posedge clk);
    #1;
    reset = 1'b0;

    // Enumerate the combinations in the same order as the CSV:
    // reset, enable, input_a, input_b.
    for (i = 0; i < 16; i = i + 1) begin
        {reset, enable, input_a, input_b} = i[3:0];
        @(posedge clk);
        #1;
        $display("Case=%0d Reset=%b Enable=%b A=%b B=%b Output=%b",
                 i+1, reset, enable, input_a, input_b, output_y);
    end

    $finish;
end

endmodule
