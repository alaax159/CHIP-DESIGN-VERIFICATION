verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st49/hw4/simv" -args
debImport "-dbdir" "/home/st49/hw4/simv.daidir"
debLoadSimResult /home/st49/hw4/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "1370" "666" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcHBSelect "top.mif" -win $_nTrace1
srcSetScope "top.mif" -delim "." -win $_nTrace1
srcHBSelect "top.mif" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.mif.tb_port" -win $_nTrace1
srcHBSelect "top.mif.dut_port" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.dut_port" -win $_nTrace1
srcSetScope "top.mif.dut_port" -delim "." -win $_nTrace1
srcHBSelect "top.mif.dut_port" -win $_nTrace1
srcHBSelect "top.mif.tb_port" -win $_nTrace1
srcSetScope "top.mif.tb_port" -delim "." -win $_nTrace1
srcHBSelect "top.mif.tb_port" -win $_nTrace1
srcHBSelect "top.mif.dut_port" -win $_nTrace1
srcSetScope "top.mif.dut_port" -delim "." -win $_nTrace1
srcHBSelect "top.mif.dut_port" -win $_nTrace1
srcSelect -signal "clk" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "write" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "read" -line 14 -pos 1 -win $_nTrace1
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcSelect -signal "clk" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "write" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "read" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "data_in" -line 14 -pos 1 -win $_nTrace1
srcSelect -signal "address" -line 14 -pos 1 -win $_nTrace1
srcAddSelectedToWave -clipboard -win $_nTrace1
wvDrop -win $_nWave2
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSelectGroup -win $_nWave2 {G1}
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 70.581433 -snap {("G2" 0)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetCursor -win $_nWave2 106.086033 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 154.851387 -snap {("G2" 0)}
wvZoom -win $_nWave2 232.704847 299.008617
wvZoom -win $_nWave2 244.571794 250.617220
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
srcHBSelect "top.mif.cb" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBSelect "top.mif.cb" -win $_nTrace1
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
verdiWindowResize -win $_Verdi_1 "1025" "822" "900" "700"
debExit
