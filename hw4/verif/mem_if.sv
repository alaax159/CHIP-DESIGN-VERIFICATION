interface mem_if (input logic clk);
  logic        write;
  logic        read;
  logic [7:0]  data_in;
  logic [15:0] address;
  logic [8:0]  data_out;

  clocking cb @(posedge clk);
    output write, read, data_in, address;
    input  data_out;
  endclocking

  modport dut_port (
    input  clk, write, read, data_in, address,
    output data_out
  );

  modport tb_port (clocking cb);

  property no_simultaneous_rw;
    @(posedge clk) not (read && write);
  endproperty
  rw_check : assert property (no_simultaneous_rw)
    else $error("[%0t] CHECKER ERROR: read and write asserted simultaneously!", $time);

endinterface
