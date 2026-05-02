verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st49/HW3/simv" -args
debImport "-dbdir" "/home/st49/HW3/simv.daidir"
debLoadSimResult /home/st49/HW3/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "1370" "666" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.in1\[7:0\]"
srcSignalViewSelect "adder_tb.clk"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset" "adder_tb.sum\[8:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset" "adder_tb.sum\[8:0\]" "adder_tb.in_q1\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset" "adder_tb.sum\[8:0\]" "adder_tb.in_q1\[7:0\]" \
           "adder_tb.in_q2\[7:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset" "adder_tb.sum\[8:0\]" "adder_tb.in_q1\[7:0\]" \
           "adder_tb.in_q2\[7:0\]" "adder_tb.out_q\[8:0\]"
srcSignalViewSelect "adder_tb.clk" "adder_tb.in1\[7:0\]" "adder_tb.in2\[7:0\]" \
           "adder_tb.reset" "adder_tb.sum\[8:0\]" "adder_tb.in_q1\[7:0\]" \
           "adder_tb.in_q2\[7:0\]" "adder_tb.out_q\[8:0\]" \
           "adder_tb.expected_q\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvSetCursor -win $_nWave2 80.285697 -snap {("G2" 0)}
verdiSetActWin -win $_nWave2
verdiSetActWin -dock widgetDock_<Signal_List>
debExit
