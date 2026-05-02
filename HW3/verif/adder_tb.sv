module adder_tb;

    localparam WIDTH = 8;
    localparam NUM_TESTS = 100;
    localparam DUT_DELAY = 5;

    logic clk;
    logic reset;
    logic [WIDTH-1:0] in1, in2;
    logic [WIDTH:0]   sum;

    // ------------------------------------------------------------
    // Queues
    // ------------------------------------------------------------
    logic [WIDTH-1:0] in_q1      [$];   // input operand 1 queue
    logic [WIDTH-1:0] in_q2      [$];   // input operand 2 queue
    logic [WIDTH:0]   expected_q [$];   // expected sum queue
    logic [WIDTH:0]   out_q      [$];   // DUT output queue

    // error counter for final status
    int error_count = 0;

    adder #(.WIDTH(WIDTH)) dut (
        .clk   (clk),
        .reset (reset),
        .in1   (in1),
        .in2   (in2),
        .sum   (sum)
    );


    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, adder_tb);
    end


    initial clk = 0;
    always #5 clk = ~clk;


    initial begin
        logic [WIDTH-1:0] a, b;
        logic [WIDTH:0]   exp;

        // Reset handling : start with reset = 1, then deassert
        reset = 1;
        in1   = '0;
        in2   = '0;
        #20;
        reset = 0;

        // Fill the two input queues and the expected queue with 100 values
        for (int i = 0; i < NUM_TESTS; i++) begin
            a   = $random;
            b   = $random;
            exp = a + b;
            in_q1.push_back(a);
            in_q2.push_back(b);
            expected_q.push_back(exp);
        end

        $display("[%0t] Filled input queues with %0d values. Starting tasks.",
                 $time, NUM_TESTS);

        // fork/join : run the three tasks as parallel threads
        fork
            driver();
            monitor();
            checker();
        join
    end

    // ------------------------------------------------------------
    // Task 1 : Driver
    task driver();
        logic [WIDTH-1:0] a, b;
        begin
            // align with the first rising edge after reset
            @(posedge clk);
            while (in_q1.size() > 0 && in_q2.size() > 0) begin
                a = in_q1.pop_front();
                b = in_q2.pop_front();
                in1 <= a;
                in2 <= b;
                @(posedge clk);
            end
            // stop driving
            in1 <= '0;
            in2 <= '0;
        end
    endtask

    // ------------------------------------------------------------
    // Task 2 : Monitor
    task monitor();
        begin
            // wait for DUT delay so we skip the initial empty pipeline stages
            repeat (DUT_DELAY + 1) @(posedge clk);
            repeat (NUM_TESTS) begin
                // sample just after the rising edge
                #1;
                out_q.push_back(sum);
                @(posedge clk);
            end
        end
    endtask

    // ------------------------------------------------------------
    // Task 3 : Checker
    task checker();
        logic [WIDTH:0] exp_val;
        logic [WIDTH:0] dut_val;
        int idx;
        begin
            idx = 0;
            repeat (NUM_TESTS) begin
                // wait until both queues have data
                wait (out_q.size() > 0 && expected_q.size() > 0);

                exp_val = expected_q.pop_front();
                dut_val = out_q.pop_front();

                if (dut_val !== exp_val) begin
                    $display("[%0t] ERROR at test %0d : expected = %0d (0x%0h), got = %0d (0x%0h)",
                             $time, idx, exp_val, exp_val, dut_val, dut_val);
                    error_count++;
                end
                else begin
                    $display("[%0t] PASS  at test %0d : sum = %0d (0x%0h)",
                             $time, idx, dut_val, dut_val);
                end
                idx++;
            end

            // Final test status
            $display("------------------------------------------------------------");
            if (error_count == 0)
                $display("TEST PASSED : all %0d results matched.", NUM_TESTS);
            else
                $display("TEST FAILED : %0d errors out of %0d tests.",
                         error_count, NUM_TESTS);
            $display("------------------------------------------------------------");

            $finish;
        end
    endtask

    initial begin
        #50000;
        $display("TIMEOUT : simulation exceeded time limit.");
        $finish;
    end

endmodule