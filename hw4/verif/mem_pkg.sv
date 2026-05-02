package mem_pkg;
  class Transaction;
    rand logic [15:0] address;
    rand logic [7:0]  data_in;
    logic [8:0]       data_out;
    logic [7:0]       expected_data;
    static int        error = 0;

    function new();
      address = $urandom;
      data_in = $urandom;
    endfunction

    function void print_data_out();
      $display("[%0t] READ  addr=0x%04h  data_out[7:0]=0x%02h  parity=%b",
               $time, address, data_out[7:0], data_out[8]);
    endfunction

    static function void print_error();
      $display("[%0t] ===== Total Errors: %0d =====", $time, error);
    endfunction

    function void check();
      if (data_out[7:0] !== expected_data) begin
        $display("[%0t] FAIL  addr=0x%04h  expected=0x%02h  got=0x%02h",
                 $time, address, expected_data, data_out[7:0]);
        error++;
      end else begin
        $display("[%0t] PASS  addr=0x%04h  data=0x%02h", $time, address, data_out[7:0]);
      end
    endfunction

    function Transaction copy();
      Transaction t   = new();
      t.address       = this.address;
      t.data_in       = this.data_in;
      t.data_out      = this.data_out;
      t.expected_data = this.expected_data;
      return t;
    endfunction
  endclass
endpackage
