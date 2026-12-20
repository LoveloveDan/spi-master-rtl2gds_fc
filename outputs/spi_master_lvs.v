// Fusion Compiler Version X-2025.06-SP3 Verilog Writer
// Generated on 12/20/2026 at 16:59:12
// Library Name: spi_master.dlib
// Block Name: 06_final
// User Label: 
// Write Command: write_verilog -include { pg_netlist } ../outputs/spi_master_lvs.v
module spi_master ( clk , rst_n , start , clk_div , tx_data , rx_data , busy , 
    done , miso , sclk , mosi , cs_n , VDD , VSS ) ;
input  clk ;
input  rst_n ;
input  start ;
input  [7:0] clk_div ;
input  [7:0] tx_data ;
output [7:0] rx_data ;
output busy ;
output done ;
input  miso ;
output sclk ;
output mosi ;
output cs_n ;
input  VDD ;
input  VSS ;

wire [1:0] state ;
wire [6:0] div_cnt ;
wire [2:0] bit_cnt ;
wire [7:1] tx_shift ;
wire [7:0] rx_shift ;

NAND2X0_HVT ctmi_558 ( .A1 ( HFSNET_18 ) , .A2 ( state[1] ) , .Y ( N44 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_559 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[6] ) , .Y ( N34 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_560 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[5] ) , .Y ( N35 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_561 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[4] ) , .Y ( N36 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_562 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[3] ) , .Y ( N37 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT done_reg ( .D ( state[1] ) , .CLK ( clk_clock_gate_busy_reg ) , 
    .RSTB ( rst_n ) , .Q ( aps_rename_10_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \bit_cnt_reg[2] ( .D ( N23 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( bit_cnt[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[5] ( .D ( N16 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( rst_n ) , 
    .Q ( div_cnt[5] ) , .QN ( ctmn_431 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \state_reg[0] ( .D ( SEQMAP_NET_287 ) , .SI ( VSS ) , 
    .SE ( VSS ) , .CLK ( clk ) , .RSTB ( HFSNET_16 ) , .Q ( state[0] ) , 
    .QN ( ctmn_458 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFASX1_HVT \state_reg[1] ( .D ( ctmn_455 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk ) , .SETB ( HFSNET_16 ) , .Q ( ctmn_447 ) , .QN ( state[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[4] ( .D ( N17 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( rst_n ) , 
    .Q ( div_cnt[4] ) , .QN ( ctmn_439 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[3] ( .D ( N18 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( div_cnt[3] ) , .QN ( ctmn_432 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0_RVT ctmi_524 ( .A1 ( bit_cnt[2] ) , .A2 ( ctmn_451 ) , 
    .A3 ( ctmn_452 ) , .A4 ( phfnn_9 ) , .Y ( ctmn_455 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AOI21X1_RVT ctmi_541 ( .A1 ( ctmn_429 ) , .A2 ( ctmn_467 ) , 
    .A3 ( HFSNET_13 ) , .Y ( N14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[0] ( .D ( N21 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( rst_n ) , 
    .Q ( div_cnt[0] ) , .QN ( ctmn_435 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_530 ( .A1 ( N13 ) , .A2 ( ctmn_455 ) , .Y ( SEQMAP_NET_287 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \bit_cnt_reg[1] ( .D ( N24 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( bit_cnt[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \bit_cnt_reg[0] ( .D ( N25 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( bit_cnt[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[7] ( .D ( N26 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[6] ( .D ( N27 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[5] ( .D ( N28 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[4] ( .D ( N29 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[3] ( .D ( N30 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[2] ( .D ( N31 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \tx_shift_reg[1] ( .D ( N32 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_tx_shift_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( tx_shift[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[7] ( .D ( N34 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[7] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT busy_reg ( .D ( SEQMAP_NET_279 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_busy_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_9_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[6] ( .D ( N35 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[6] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[5] ( .D ( N36 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[5] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[4] ( .D ( N37 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[4] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[3] ( .D ( N38 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[3] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[2] ( .D ( N39 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[2] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[1] ( .D ( N40 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[1] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \rx_shift_reg[0] ( .D ( N41 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_rx_shift_reg ) , .RSTB ( rst_n ) , 
    .Q ( rx_shift[0] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_563 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[2] ) , .Y ( N38 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[6] ( .D ( rx_shift[6] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_2_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[5] ( .D ( rx_shift[5] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_3_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[4] ( .D ( rx_shift[4] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_4_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[3] ( .D ( rx_shift[3] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_5_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[2] ( .D ( rx_shift[2] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_6_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[1] ( .D ( rx_shift[1] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_7_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[0] ( .D ( rx_shift[0] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_8_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFASX1_HVT cs_n_reg ( .D ( SEQMAP_NET_275 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_busy_reg ) , .SETB ( rst_n ) , 
    .Q ( aps_rename_13_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[6] ( .D ( N15 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( rst_n ) , 
    .Q ( div_cnt[6] ) , .QN ( ctmn_430 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_564 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[1] ) , .Y ( N39 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1_RVT ctmi_568 ( .A1 ( phfnn_9 ) , .A2 ( bit_cnt[2] ) , 
    .A3 ( HFSNET_18 ) , .Y ( N23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_41 ( .A1 ( HFSNET_18 ) , .A2 ( ctmn_447 ) , .Y ( ctmn_451 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DFFARX1_HVT \rx_data_reg[7] ( .D ( rx_shift[7] ) , 
    .CLK ( clk_clock_gate_rx_data_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_1_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_565 ( .A1 ( HFSNET_18 ) , .A2 ( rx_shift[0] ) , .Y ( N40 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_566 ( .A1 ( HFSNET_18 ) , .A2 ( miso ) , .Y ( N41 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_567 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[0] ) , .Y ( N32 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT sclk_reg ( .D ( SEQMAP_NET_291 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_busy_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_11_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_74 ( .A1 ( phfnn_8 ) , .A2 ( phfnn_8 ) , .A3 ( div_cnt[0] ) , 
    .A4 ( div_cnt[1] ) , .A5 ( ctmn_445 ) , .Y ( N20 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0_RVT ctmi_570 ( .A1 ( HFSNET_17 ) , .A2 ( bit_cnt[0] ) , .Y ( N25 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1_RVT ctmi_571 ( .A1 ( aps_rename_13_ ) , .A2 ( HFSNET_17 ) , 
    .A3 ( phfnn_10 ) , .Y ( SEQMAP_NET_275 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO21X1_RVT ctmi_572 ( .A1 ( HFSNET_18 ) , .A2 ( busy ) , .A3 ( ctmn_471 ) , 
    .Y ( SEQMAP_NET_279 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_57 ( .A ( ctmn_470 ) , .Y ( phfnn_8 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_574 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[6] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[6] ) , .Y ( N26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_575 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[5] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[5] ) , .Y ( N27 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_576 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[4] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[4] ) , .Y ( N28 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_577 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[3] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[3] ) , .Y ( N29 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_578 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[2] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[2] ) , .Y ( N30 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_579 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[1] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[1] ) , .Y ( N31 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[7] ( .D ( N14 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( HFSNET_16 ) , 
    .QN ( ctmn_429 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_58 ( .A ( ctmn_453 ) , .Y ( phfnn_9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[2] ( .D ( N19 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( HFSNET_16 ) , 
    .Q ( div_cnt[2] ) , .QN ( ctmn_433 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X0_RVT ctmi_542 ( .A1 ( div_cnt[6] ) , .A2 ( phfnn_13 ) , 
    .Y ( ctmn_467 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1_RVT ctmi_526 ( .A1 ( aps_rename_11_ ) , .A2 ( phfnn_11 ) , 
    .A3 ( HFSNET_14 ) , .Y ( ctmn_452 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X1_HVT ctmi_527 ( .A1 ( bit_cnt[0] ) , .A2 ( bit_cnt[1] ) , 
    .Y ( ctmn_453 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_59 ( .A ( ctmn_471 ) , .Y ( phfnn_10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1_HVT \div_cnt_reg[1] ( .D ( N20 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_div_cnt_reg ) , .RSTB ( rst_n ) , 
    .Q ( div_cnt[1] ) , .QN ( ctmn_436 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X0_RVT ctmi_532 ( .A1 ( ctmn_452 ) , .A2 ( SEQMAP_NET_287 ) , 
    .Y ( ctmn_457 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_60 ( .A ( ctmn_451 ) , .Y ( phfnn_11 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_75 ( .A1 ( ctmn_445 ) , .A2 ( ctmn_445 ) , .A3 ( ctmn_470 ) , 
    .A4 ( div_cnt[2] ) , .A5 ( ctmn_468 ) , .Y ( N19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND2X0_RVT ctmi_539 ( .A1 ( ctmn_449 ) , .A2 ( phfnn_10 ) , .Y ( N33 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X1_HVT ctmi_543 ( .A1 ( div_cnt[5] ) , .A2 ( phfnn_12 ) , 
    .Y ( ctmn_465 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X1_HVT ctmi_544 ( .A1 ( div_cnt[4] ) , .A2 ( ctmn_462 ) , 
    .Y ( ctmn_463 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_557 ( .A1 ( ctmn_435 ) , .A2 ( ctmn_445 ) , .Y ( N21 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AOI221X1_RVT ctmi_76 ( .A1 ( HFSNET_13 ) , .A2 ( HFSNET_13 ) , 
    .A3 ( ctmn_468 ) , .A4 ( ctmn_432 ) , .A5 ( ctmn_462 ) , .Y ( N18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_77 ( .A1 ( ctmn_445 ) , .A2 ( ctmn_445 ) , .A3 ( ctmn_462 ) , 
    .A4 ( div_cnt[4] ) , .A5 ( ctmn_463 ) , .Y ( N17 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_78 ( .A1 ( ctmn_445 ) , .A2 ( ctmn_445 ) , .A3 ( phfnn_12 ) , 
    .A4 ( div_cnt[5] ) , .A5 ( ctmn_465 ) , .Y ( N16 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_79 ( .A1 ( ctmn_445 ) , .A2 ( ctmn_445 ) , .A3 ( phfnn_13 ) , 
    .A4 ( div_cnt[6] ) , .A5 ( ctmn_467 ) , .Y ( N15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_80 ( .A1 ( ctmn_453 ) , .A2 ( ctmn_453 ) , 
    .A3 ( bit_cnt[0] ) , .A4 ( bit_cnt[1] ) , .A5 ( HFSNET_18 ) , .Y ( N24 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA221X1_RVT ctmi_73 ( .A1 ( tmp_net16 ) , .A2 ( ctmn_457 ) , 
    .A3 ( aps_rename_12_ ) , .A4 ( N22 ) , .A5 ( ctmn_459 ) , 
    .Y ( SEQMAP_NET_295 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND3X1_HVT ctmi_552 ( .A1 ( div_cnt[2] ) , .A2 ( div_cnt[0] ) , 
    .A3 ( div_cnt[1] ) , .Y ( ctmn_468 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_61 ( .A ( ctmn_463 ) , .Y ( phfnn_12 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_62 ( .A ( ctmn_465 ) , .Y ( phfnn_13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
CGLPPRX2_HVT clock_gate_tx_shift_reg ( .CLK ( clk ) , .EN ( N22 ) , 
    .SE ( VSS ) , .GCLK ( clk_clock_gate_tx_shift_reg ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
CGLPPRX2_HVT clock_gate_div_cnt_reg ( .CLK ( clk ) , .EN ( N13 ) , 
    .SE ( VSS ) , .GCLK ( clk_clock_gate_div_cnt_reg ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
CGLPPRX2_RVT clock_gate_busy_reg ( .CLK ( clk ) , .EN ( N44 ) , .SE ( VSS ) , 
    .GCLK ( clk_clock_gate_busy_reg ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
CGLPPRX2_HVT clock_gate_rx_data_reg ( .CLK ( clk ) , .EN ( N42 ) , 
    .SE ( VSS ) , .GCLK ( clk_clock_gate_rx_data_reg ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
CGLPPRX2_HVT clock_gate_rx_shift_reg ( .CLK ( clk ) , .EN ( N33 ) , 
    .SE ( VSS ) , .GCLK ( clk_clock_gate_rx_shift_reg ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0_HVT HFSINV_53_94 ( .A ( ctmn_445 ) , .Y ( HFSNET_13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND4X1_RVT ctmi_545 ( .A1 ( div_cnt[3] ) , .A2 ( div_cnt[2] ) , 
    .A3 ( div_cnt[0] ) , .A4 ( div_cnt[1] ) , .Y ( ctmn_462 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0_HVT phfnr_buf_64 ( .A ( ctmn_449 ) , .Y ( phfnn_15 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_81 ( .A ( aps_rename_10_ ) , .Y ( done ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA21X1_RVT ctmi_531 ( .A1 ( HFSNET_18 ) , .A2 ( start ) , .A3 ( ctmn_447 ) , 
    .Y ( N13 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_82 ( .A ( aps_rename_8_ ) , .Y ( rx_data[0] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT ctmi_533 ( .A ( ctmn_457 ) , .Y ( N22 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_83 ( .A ( aps_rename_7_ ) , .Y ( rx_data[1] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO221X1_RVT ctmi_501 ( .A1 ( sclk ) , .A2 ( state[1] ) , .A3 ( sclk ) , 
    .A4 ( ctmn_445 ) , .A5 ( phfnn_15 ) , .Y ( SEQMAP_NET_291 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1_RVT ctmTdsLR_1_101 ( .A1 ( HFSNET_17 ) , .A2 ( tx_data[7] ) , 
    .A3 ( HFSNET_18 ) , .A4 ( tx_shift[7] ) , .Y ( tmp_net16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA222X1_RVT ctmi_503 ( .A1 ( ctmn_429 ) , .A2 ( clk_div[7] ) , 
    .A3 ( ctmn_429 ) , .A4 ( ctmn_443 ) , .A5 ( clk_div[7] ) , 
    .A6 ( ctmn_443 ) , .Y ( ctmn_444 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND3X1_RVT ctmi_43 ( .A1 ( start ) , .A2 ( HFSNET_17 ) , .A3 ( ctmn_447 ) , 
    .Y ( ctmn_471 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA222X1_RVT ctmi_505 ( .A1 ( ctmn_430 ) , .A2 ( clk_div[6] ) , 
    .A3 ( ctmn_430 ) , .A4 ( ctmn_442 ) , .A5 ( clk_div[6] ) , 
    .A6 ( ctmn_442 ) , .Y ( ctmn_443 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_84 ( .A ( aps_rename_6_ ) , .Y ( rx_data[2] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_507 ( .A1 ( clk_div[5] ) , .A2 ( ctmn_431 ) , 
    .A3 ( ctmn_440 ) , .A4 ( ctmn_441 ) , .Y ( ctmn_442 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_45 ( .A1 ( state[1] ) , .A2 ( HFSNET_17 ) , .Y ( N42 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO222X1_RVT ctmi_509 ( .A1 ( ctmn_432 ) , .A2 ( clk_div[3] ) , 
    .A3 ( ctmn_434 ) , .A4 ( ctmn_438 ) , .A5 ( ctmn_439 ) , 
    .A6 ( clk_div[4] ) , .Y ( ctmn_440 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT ctmi_46 ( .A ( N42 ) , .Y ( ctmn_459 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA22X1_RVT ctmi_511 ( .A1 ( clk_div[3] ) , .A2 ( ctmn_432 ) , 
    .A3 ( ctmn_433 ) , .A4 ( clk_div[2] ) , .Y ( ctmn_434 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND2X1_RVT ctmi_47 ( .A1 ( div_cnt[0] ) , .A2 ( div_cnt[1] ) , 
    .Y ( ctmn_470 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO222X1_RVT ctmi_513 ( .A1 ( ctmn_437 ) , .A2 ( ctmn_436 ) , 
    .A3 ( ctmn_437 ) , .A4 ( clk_div[1] ) , .A5 ( clk_div[2] ) , 
    .A6 ( ctmn_433 ) , .Y ( ctmn_438 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1_RVT ctmi_514 ( .A1 ( clk_div[0] ) , .A2 ( ctmn_435 ) , 
    .A3 ( ctmn_436 ) , .A4 ( clk_div[1] ) , .Y ( ctmn_437 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_85 ( .A ( aps_rename_5_ ) , .Y ( rx_data[3] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_86 ( .A ( aps_rename_4_ ) , .Y ( rx_data[4] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_87 ( .A ( aps_rename_3_ ) , .Y ( rx_data[5] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA22X1_RVT ctmi_518 ( .A1 ( clk_div[5] ) , .A2 ( ctmn_431 ) , 
    .A3 ( ctmn_439 ) , .A4 ( clk_div[4] ) , .Y ( ctmn_441 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_88 ( .A ( aps_rename_2_ ) , .Y ( rx_data[6] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OR3X1_RVT ctmi_520 ( .A1 ( aps_rename_11_ ) , .A2 ( ctmn_444 ) , 
    .A3 ( phfnn_11 ) , .Y ( ctmn_449 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_89 ( .A ( aps_rename_1_ ) , .Y ( rx_data[7] ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_34_90 ( .A ( aps_rename_9_ ) , .Y ( busy ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_4_91 ( .A ( aps_rename_13_ ) , .Y ( cs_n ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_11_92 ( .A ( aps_rename_12_ ) , .Y ( mosi ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1_HVT mosi_reg ( .D ( SEQMAP_NET_295 ) , .SI ( VSS ) , .SE ( VSS ) , 
    .CLK ( clk_clock_gate_busy_reg ) , .RSTB ( rst_n ) , 
    .Q ( aps_rename_12_ ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_100_93 ( .A ( aps_rename_11_ ) , .Y ( sclk ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0_HVT HFSINV_448_95 ( .A ( ctmn_445 ) , .Y ( HFSNET_14 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AND2X2_RVT ctmi_502 ( .A1 ( HFSNET_18 ) , .A2 ( ctmn_444 ) , .Y ( ctmn_445 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_65_98 ( .A ( rst_n ) , .Y ( HFSNET_16 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_487_99 ( .A ( ctmn_458 ) , .Y ( HFSNET_17 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4_HVT HFSBUF_470_100 ( .A ( state[0] ) , .Y ( HFSNET_18 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


