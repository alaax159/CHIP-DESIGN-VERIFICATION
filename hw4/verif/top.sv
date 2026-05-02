module top;
  logic clk;
  initial  clk = 0;
  always #50 clk = ~clk;   // 10 MHz  (100 ns period)

  initial begin
    $fsdbDumpfile("waves.fsdb");
    $fsdbDumpvars(0, top);
  end

  mem_if   mif  (.clk(clk));
  my_mem   dut  (.mif(mif));
  mem_test test (.mif(mif));
endmodule
