program mem_test (mem_if.tb_port mif);
  import mem_pkg::*;

  Transaction gen_q [$];
  Transaction drv_q [$];
  Transaction mon_q [$];

  task generate_transactions (int n);
    for (int i = 0; i < n; i++) begin
      Transaction t = new();
      gen_q.push_back(t);
      $display("[%0t] GEN [%0d]  addr=0x%04h  data_in=0x%02h",
               $time, i, t.address, t.data_in);
    end
  endtask

  task drive_transactions ();
    Transaction t;
    while (gen_q.size() > 0) begin
      t = gen_q.pop_front();
      t.expected_data = t.data_in;
      // Write cycle
      mif.cb.write   <= 1;
      mif.cb.read    <= 0;
      mif.cb.address <= t.address;
      mif.cb.data_in <= t.data_in;
      @(mif.cb);
      // Read cycle
      mif.cb.write   <= 0;
      mif.cb.read    <= 1;
      mif.cb.address <= t.address;
      mif.cb.data_in <= 8'h00;
      @(mif.cb);
      // Idle + sample
      mif.cb.read <= 0;
      @(mif.cb);
      t.data_out = mif.cb.data_out;
      drv_q.push_back(t);
      $display("[%0t] DRV  addr=0x%04h  data_out=0x%02h",
               $time, t.address, t.data_out[7:0]);
    end
    mif.cb.write <= 0;
    mif.cb.read  <= 0;
  endtask

  task collect_output ();
    Transaction t;
    while (drv_q.size() > 0) begin
      t = drv_q.pop_front();
      t.print_data_out();
      mon_q.push_back(t);
    end
  endtask

  task check_results ();
    Transaction t;
    while (mon_q.size() > 0) begin
      t = mon_q.pop_front();
      t.check();
    end
    Transaction::print_error();
  endtask

  initial begin
    mif.cb.write   <= 0;
    mif.cb.read    <= 0;
    mif.cb.address <= 0;
    mif.cb.data_in <= 0;
    @(mif.cb);
    $display("[%0t] ===== Test Start =====", $time);
    generate_transactions(10);
    drive_transactions();
    collect_output();
    check_results();
    $display("[%0t] ===== Test End =====", $time);
    $finish;
  end
endprogram
