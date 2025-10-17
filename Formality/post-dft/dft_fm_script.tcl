
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

######################### Formality Setup File ###########################

set synopsys_auto_setup true

set_svf "/home/IC/Projects/System/Backend/DFT/SYS_TOP_dft.svf"


set SSLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

######################### Reference Container ############################

## Read Reference technology libraries
read_db -container r "$TTLIB"
read_db -container r "$SSLIB"
read_db -container r "$FFLIB"

## Read Reference Design Files
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/ALU_TOP.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/ARITHMETIC_UNIT.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/LOGIC_UNIT.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/SHIFT_UNIT.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/CMP_UNIT.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ALU/DECODER_2x4.v"

read_verilog -container r "/home/IC/Projects/System/RTL/ASYNC_FIFO/ASYNC_FIFO.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ASYNC_FIFO/FIFO_MEM_CNTRL.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ASYNC_FIFO/FIFO_RD.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ASYNC_FIFO/FIFO_WR.v"
read_verilog -container r "/home/IC/Projects/System/RTL/ASYNC_FIFO/DF_SYNC.v"

read_verilog -container r "/home/IC/Projects/System/RTL/CLKDIV_MUX/MUX_CLKDIV.v"
read_verilog -container r "/home/IC/Projects/System/RTL/Clock_Divider/CLK_Divider.v"
#read_verilog -container r "/home/IC/Projects/System/RTL/Clock_Gating/CLK_GATE.v"
read_verilog -container r "/home/IC/Projects/System/RTL/DATA_SYNC/DATA_SYNC.v"
read_verilog -container r "/home/IC/Projects/System/RTL/PULSE_GEN/PULSE_GEN.v"
read_verilog -container r "/home/IC/Projects/System/RTL/RegFile/Regfile_8x16.v"
read_verilog -container r "/home/IC/Projects/System/RTL/RST_SYNC/RST_SYNC.v"
read_verilog -container r "/home/IC/Projects/System/RTL/SYS_CTRL/SYS_CTRL.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TOP/UART_TOP.v"

read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/UART_RX_TOP.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/UART_RX_FSM.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Stop_Check.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Start_Check.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Parity_Check.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Data_Sampling.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Deserializer.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_RX/Edge_bit_Counter.v"

read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TX/UART_TX_TOP.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TX/UART_TX_FSM.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TX/UART_TX_MUX.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TX/UART_TX_ParityCalc.v"
read_verilog -container r "/home/IC/Projects/System/RTL/UART/UART_TX/UART_TX_serializer.v"

read_verilog -container r "/home/IC/Projects/System/RTL/TOP/SYS_TOP_dft.v"

## set the top Reference Design 
set_top SYS_TOP


######################## Implementation Container #########################

## Read Implementation technology libraries
read_db -container i "$TTLIB"
read_db -container i "$SSLIB"
read_db -container i "$FFLIB"

## Read Implementation Design Files
read_verilog -netlist -container i "/home/IC/Projects/System/Backend/DFT/netlists/SYS_TOP_dft.v"
 
## set the top Implementation Design
set_top SYS_TOP


############################### Don't verify #################################

# do not verify scan in & scan out ports as a compare point as it is existed only after synthesis and not existed in the RTL

#scan in
set_dont_verify_points -type port r:/WORK/*/SI[*]
set_dont_verify_points -type port i:/WORK/*/SI[*]

#scan_out
set_dont_verify_points -type port r:/WORK/*/SO[*]
set_dont_verify_points -type port i:/WORK/*/SO[*]

############################### constants #####################################

# all atpg enable(test_mode, scan_enable) are zero during formal compare

#test_mode
set_constant r:/WORK/*/test_mode 0
set_constant i:/WORK/*/test_mode 0

#scan_enable
set_constant r:/WORK/*/SE 0
set_constant i:/WORK/*/SE 0

########################### matching Compare points ##########################

match

################################# verify #####################################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

report_passing_points > "reports/passing_points.rpt"
report_failing_points > "reports/failing_points.rpt"
report_aborted_points > "reports/aborted_points.rpt"
report_unverified_points > "reports/unverified_points.rpt"


start_gui
