/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Fri Oct 17 07:01:02 2025
/////////////////////////////////////////////////////////////


module RST_SYNC_NUM_STAGES2_test_0 ( RST, CLK, SYNC_RST, test_si, test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST;
  wire   \SYNC_RST_reg[0] ;

  SDFFRQX2M \SYNC_RST_reg_reg[0]  ( .D(1'b1), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(\SYNC_RST_reg[0] ) );
  SDFFRQX1M \SYNC_RST_reg_reg[1]  ( .D(\SYNC_RST_reg[0] ), .SI(
        \SYNC_RST_reg[0] ), .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule


module RST_SYNC_NUM_STAGES2_test_1 ( RST, CLK, SYNC_RST, test_si, test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST;
  wire   \SYNC_RST_reg[0] ;

  SDFFRQX2M \SYNC_RST_reg_reg[0]  ( .D(1'b1), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(\SYNC_RST_reg[0] ) );
  SDFFRQX1M \SYNC_RST_reg_reg[1]  ( .D(\SYNC_RST_reg[0] ), .SI(
        \SYNC_RST_reg[0] ), .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8_test_1 ( unsync_bus, bus_enable, CLK, 
        RST, sync_bus, enable_pulse, test_si, test_se );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST, test_si, test_se;
  output enable_pulse;
  wire   enable_flop, n1, n4, n6, n8, n10, n12, n14, n16, n18, n22;
  wire   [1:0] multisync_flop;

  SDFFRQX2M \sync_bus_reg[7]  ( .D(n18), .SI(sync_bus[6]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[7]) );
  SDFFRQX2M \sync_bus_reg[6]  ( .D(n16), .SI(sync_bus[5]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[6]) );
  SDFFRQX2M \sync_bus_reg[5]  ( .D(n14), .SI(sync_bus[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[5]) );
  SDFFRQX2M \sync_bus_reg[4]  ( .D(n12), .SI(sync_bus[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[4]) );
  SDFFRQX2M \sync_bus_reg[3]  ( .D(n10), .SI(sync_bus[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[3]) );
  SDFFRQX2M \sync_bus_reg[2]  ( .D(n8), .SI(sync_bus[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[2]) );
  SDFFRQX2M \sync_bus_reg[1]  ( .D(n6), .SI(sync_bus[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[1]) );
  SDFFRQX2M \sync_bus_reg[0]  ( .D(n4), .SI(multisync_flop[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  SDFFRQX2M enable_flop_reg ( .D(multisync_flop[1]), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(enable_flop) );
  SDFFRQX2M enable_pulse_reg ( .D(n22), .SI(enable_flop), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(enable_pulse) );
  SDFFRQX2M \multisync_flop_reg[1]  ( .D(multisync_flop[0]), .SI(
        multisync_flop[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(
        multisync_flop[1]) );
  SDFFRQX2M \multisync_flop_reg[0]  ( .D(bus_enable), .SI(enable_pulse), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(multisync_flop[0]) );
  INVX2M U3 ( .A(n1), .Y(n22) );
  NAND2BX2M U4 ( .AN(enable_flop), .B(multisync_flop[1]), .Y(n1) );
  AO22X1M U5 ( .A0(unsync_bus[0]), .A1(n22), .B0(sync_bus[0]), .B1(n1), .Y(n4)
         );
  AO22X1M U6 ( .A0(unsync_bus[1]), .A1(n22), .B0(sync_bus[1]), .B1(n1), .Y(n6)
         );
  AO22X1M U7 ( .A0(unsync_bus[2]), .A1(n22), .B0(sync_bus[2]), .B1(n1), .Y(n8)
         );
  AO22X1M U8 ( .A0(unsync_bus[3]), .A1(n22), .B0(sync_bus[3]), .B1(n1), .Y(n10) );
  AO22X1M U9 ( .A0(unsync_bus[4]), .A1(n22), .B0(sync_bus[4]), .B1(n1), .Y(n12) );
  AO22X1M U10 ( .A0(unsync_bus[5]), .A1(n22), .B0(sync_bus[5]), .B1(n1), .Y(
        n14) );
  AO22X1M U11 ( .A0(unsync_bus[6]), .A1(n22), .B0(sync_bus[6]), .B1(n1), .Y(
        n16) );
  AO22X1M U12 ( .A0(unsync_bus[7]), .A1(n22), .B0(sync_bus[7]), .B1(n1), .Y(
        n18) );
endmodule


module FIFO_MEM_CNTRL_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4_test_1 ( WR_DATA, 
        WR_ADDR, RD_ADDR, W_CLK, W_INC, W_RST, FULL, RD_DATA, test_si2, 
        test_si1, test_so2, test_so1, test_se );
  input [7:0] WR_DATA;
  input [2:0] WR_ADDR;
  input [2:0] RD_ADDR;
  output [7:0] RD_DATA;
  input W_CLK, W_INC, W_RST, FULL, test_si2, test_si1, test_se;
  output test_so2, test_so1;
  wire   N10, N11, N12, \MEM[0][7] , \MEM[0][6] , \MEM[0][5] , \MEM[0][4] ,
         \MEM[0][3] , \MEM[0][2] , \MEM[0][1] , \MEM[0][0] , \MEM[1][7] ,
         \MEM[1][6] , \MEM[1][5] , \MEM[1][4] , \MEM[1][3] , \MEM[1][2] ,
         \MEM[1][1] , \MEM[1][0] , \MEM[2][7] , \MEM[2][6] , \MEM[2][5] ,
         \MEM[2][4] , \MEM[2][3] , \MEM[2][2] , \MEM[2][1] , \MEM[2][0] ,
         \MEM[3][7] , \MEM[3][6] , \MEM[3][5] , \MEM[3][4] , \MEM[3][3] ,
         \MEM[3][2] , \MEM[3][1] , \MEM[3][0] , \MEM[4][7] , \MEM[4][6] ,
         \MEM[4][5] , \MEM[4][4] , \MEM[4][3] , \MEM[4][2] , \MEM[4][1] ,
         \MEM[4][0] , \MEM[5][7] , \MEM[5][6] , \MEM[5][5] , \MEM[5][4] ,
         \MEM[5][3] , \MEM[5][2] , \MEM[5][1] , \MEM[5][0] , \MEM[6][7] ,
         \MEM[6][6] , \MEM[6][5] , \MEM[6][4] , \MEM[6][3] , \MEM[6][2] ,
         \MEM[6][1] , \MEM[6][0] , \MEM[7][7] , \MEM[7][6] , \MEM[7][5] ,
         \MEM[7][4] , \MEM[7][3] , \MEM[7][2] , \MEM[7][1] , \MEM[7][0] , n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n147, n148, n149, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74,
         n150, n151, n152, n153, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n163, n164, n165, n166, n167, n168, n169, n170, n171,
         n172, n173, n174, n175, n176, n177, n178, n179, n183, n184, n185,
         n186, n187;
  assign N10 = RD_ADDR[0];
  assign N11 = RD_ADDR[1];
  assign N12 = RD_ADDR[2];
  assign test_so1 = \MEM[6][6] ;
  assign test_so2 = \MEM[7][7] ;

  SDFFRQX2M \MEM_reg[1][7]  ( .D(n141), .SI(\MEM[1][6] ), .SE(n187), .CK(W_CLK), .RN(n164), .Q(\MEM[1][7] ) );
  SDFFRQX2M \MEM_reg[1][6]  ( .D(n140), .SI(\MEM[1][5] ), .SE(n186), .CK(W_CLK), .RN(n164), .Q(\MEM[1][6] ) );
  SDFFRQX2M \MEM_reg[1][5]  ( .D(n139), .SI(\MEM[1][4] ), .SE(n185), .CK(W_CLK), .RN(n164), .Q(\MEM[1][5] ) );
  SDFFRQX2M \MEM_reg[1][4]  ( .D(n138), .SI(\MEM[1][3] ), .SE(n184), .CK(W_CLK), .RN(n164), .Q(\MEM[1][4] ) );
  SDFFRQX2M \MEM_reg[1][3]  ( .D(n137), .SI(\MEM[1][2] ), .SE(n187), .CK(W_CLK), .RN(n165), .Q(\MEM[1][3] ) );
  SDFFRQX2M \MEM_reg[1][2]  ( .D(n136), .SI(\MEM[1][1] ), .SE(n186), .CK(W_CLK), .RN(n165), .Q(\MEM[1][2] ) );
  SDFFRQX2M \MEM_reg[1][1]  ( .D(n135), .SI(\MEM[1][0] ), .SE(n185), .CK(W_CLK), .RN(n165), .Q(\MEM[1][1] ) );
  SDFFRQX2M \MEM_reg[1][0]  ( .D(n134), .SI(\MEM[0][7] ), .SE(n184), .CK(W_CLK), .RN(n165), .Q(\MEM[1][0] ) );
  SDFFRQX2M \MEM_reg[5][7]  ( .D(n109), .SI(\MEM[5][6] ), .SE(n187), .CK(W_CLK), .RN(n167), .Q(\MEM[5][7] ) );
  SDFFRQX2M \MEM_reg[5][6]  ( .D(n108), .SI(\MEM[5][5] ), .SE(n186), .CK(W_CLK), .RN(n167), .Q(\MEM[5][6] ) );
  SDFFRQX2M \MEM_reg[5][5]  ( .D(n107), .SI(\MEM[5][4] ), .SE(n185), .CK(W_CLK), .RN(n167), .Q(\MEM[5][5] ) );
  SDFFRQX2M \MEM_reg[5][4]  ( .D(n106), .SI(\MEM[5][3] ), .SE(n184), .CK(W_CLK), .RN(n167), .Q(\MEM[5][4] ) );
  SDFFRQX2M \MEM_reg[5][3]  ( .D(n105), .SI(\MEM[5][2] ), .SE(n187), .CK(W_CLK), .RN(n167), .Q(\MEM[5][3] ) );
  SDFFRQX2M \MEM_reg[5][2]  ( .D(n104), .SI(\MEM[5][1] ), .SE(n186), .CK(W_CLK), .RN(n167), .Q(\MEM[5][2] ) );
  SDFFRQX2M \MEM_reg[5][1]  ( .D(n103), .SI(\MEM[5][0] ), .SE(n185), .CK(W_CLK), .RN(n167), .Q(\MEM[5][1] ) );
  SDFFRQX2M \MEM_reg[5][0]  ( .D(n102), .SI(\MEM[4][7] ), .SE(n184), .CK(W_CLK), .RN(n167), .Q(\MEM[5][0] ) );
  SDFFRQX2M \MEM_reg[3][7]  ( .D(n125), .SI(\MEM[3][6] ), .SE(n187), .CK(W_CLK), .RN(n166), .Q(\MEM[3][7] ) );
  SDFFRQX2M \MEM_reg[3][6]  ( .D(n124), .SI(\MEM[3][5] ), .SE(n186), .CK(W_CLK), .RN(n166), .Q(\MEM[3][6] ) );
  SDFFRQX2M \MEM_reg[3][5]  ( .D(n123), .SI(\MEM[3][4] ), .SE(n185), .CK(W_CLK), .RN(n166), .Q(\MEM[3][5] ) );
  SDFFRQX2M \MEM_reg[3][4]  ( .D(n122), .SI(\MEM[3][3] ), .SE(n184), .CK(W_CLK), .RN(n166), .Q(\MEM[3][4] ) );
  SDFFRQX2M \MEM_reg[3][3]  ( .D(n121), .SI(\MEM[3][2] ), .SE(n187), .CK(W_CLK), .RN(n166), .Q(\MEM[3][3] ) );
  SDFFRQX2M \MEM_reg[3][2]  ( .D(n120), .SI(\MEM[3][1] ), .SE(n186), .CK(W_CLK), .RN(n166), .Q(\MEM[3][2] ) );
  SDFFRQX2M \MEM_reg[3][1]  ( .D(n119), .SI(\MEM[3][0] ), .SE(n185), .CK(W_CLK), .RN(n166), .Q(\MEM[3][1] ) );
  SDFFRQX2M \MEM_reg[3][0]  ( .D(n118), .SI(\MEM[2][7] ), .SE(n184), .CK(W_CLK), .RN(n166), .Q(\MEM[3][0] ) );
  SDFFRQX2M \MEM_reg[7][7]  ( .D(n93), .SI(\MEM[7][6] ), .SE(n187), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[7][7] ) );
  SDFFRQX2M \MEM_reg[7][6]  ( .D(n92), .SI(\MEM[7][5] ), .SE(n186), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[7][6] ) );
  SDFFRQX2M \MEM_reg[7][5]  ( .D(n91), .SI(\MEM[7][4] ), .SE(n185), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[7][5] ) );
  SDFFRQX2M \MEM_reg[7][4]  ( .D(n90), .SI(\MEM[7][3] ), .SE(n184), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[7][4] ) );
  SDFFRQX2M \MEM_reg[7][3]  ( .D(n89), .SI(\MEM[7][2] ), .SE(n187), .CK(W_CLK), 
        .RN(n169), .Q(\MEM[7][3] ) );
  SDFFRQX2M \MEM_reg[7][2]  ( .D(n88), .SI(\MEM[7][1] ), .SE(n186), .CK(W_CLK), 
        .RN(n169), .Q(\MEM[7][2] ) );
  SDFFRQX2M \MEM_reg[7][1]  ( .D(n87), .SI(\MEM[7][0] ), .SE(n185), .CK(W_CLK), 
        .RN(n169), .Q(\MEM[7][1] ) );
  SDFFRQX2M \MEM_reg[7][0]  ( .D(n86), .SI(\MEM[6][7] ), .SE(n184), .CK(W_CLK), 
        .RN(n169), .Q(\MEM[7][0] ) );
  SDFFRQX2M \MEM_reg[2][7]  ( .D(n133), .SI(\MEM[2][6] ), .SE(n187), .CK(W_CLK), .RN(n165), .Q(\MEM[2][7] ) );
  SDFFRQX2M \MEM_reg[2][6]  ( .D(n132), .SI(\MEM[2][5] ), .SE(n186), .CK(W_CLK), .RN(n165), .Q(\MEM[2][6] ) );
  SDFFRQX2M \MEM_reg[2][5]  ( .D(n131), .SI(\MEM[2][4] ), .SE(n185), .CK(W_CLK), .RN(n165), .Q(\MEM[2][5] ) );
  SDFFRQX2M \MEM_reg[2][4]  ( .D(n130), .SI(\MEM[2][3] ), .SE(n184), .CK(W_CLK), .RN(n165), .Q(\MEM[2][4] ) );
  SDFFRQX2M \MEM_reg[2][3]  ( .D(n129), .SI(\MEM[2][2] ), .SE(n187), .CK(W_CLK), .RN(n165), .Q(\MEM[2][3] ) );
  SDFFRQX2M \MEM_reg[2][2]  ( .D(n128), .SI(\MEM[2][1] ), .SE(n186), .CK(W_CLK), .RN(n165), .Q(\MEM[2][2] ) );
  SDFFRQX2M \MEM_reg[2][1]  ( .D(n127), .SI(\MEM[2][0] ), .SE(n185), .CK(W_CLK), .RN(n165), .Q(\MEM[2][1] ) );
  SDFFRQX2M \MEM_reg[2][0]  ( .D(n126), .SI(\MEM[1][7] ), .SE(n184), .CK(W_CLK), .RN(n165), .Q(\MEM[2][0] ) );
  SDFFRQX2M \MEM_reg[6][7]  ( .D(n101), .SI(test_si2), .SE(n187), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][7] ) );
  SDFFRQX2M \MEM_reg[6][6]  ( .D(n100), .SI(\MEM[6][5] ), .SE(n186), .CK(W_CLK), .RN(n168), .Q(\MEM[6][6] ) );
  SDFFRQX2M \MEM_reg[6][5]  ( .D(n99), .SI(\MEM[6][4] ), .SE(n185), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][5] ) );
  SDFFRQX2M \MEM_reg[6][4]  ( .D(n98), .SI(\MEM[6][3] ), .SE(n184), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][4] ) );
  SDFFRQX2M \MEM_reg[6][3]  ( .D(n97), .SI(\MEM[6][2] ), .SE(n187), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][3] ) );
  SDFFRQX2M \MEM_reg[6][2]  ( .D(n96), .SI(\MEM[6][1] ), .SE(n186), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][2] ) );
  SDFFRQX2M \MEM_reg[6][1]  ( .D(n95), .SI(\MEM[6][0] ), .SE(n185), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][1] ) );
  SDFFRQX2M \MEM_reg[6][0]  ( .D(n94), .SI(\MEM[5][7] ), .SE(n184), .CK(W_CLK), 
        .RN(n168), .Q(\MEM[6][0] ) );
  SDFFRQX2M \MEM_reg[0][7]  ( .D(n149), .SI(\MEM[0][6] ), .SE(n187), .CK(W_CLK), .RN(n164), .Q(\MEM[0][7] ) );
  SDFFRQX2M \MEM_reg[0][6]  ( .D(n148), .SI(\MEM[0][5] ), .SE(n186), .CK(W_CLK), .RN(n164), .Q(\MEM[0][6] ) );
  SDFFRQX2M \MEM_reg[0][5]  ( .D(n147), .SI(\MEM[0][4] ), .SE(n185), .CK(W_CLK), .RN(n164), .Q(\MEM[0][5] ) );
  SDFFRQX2M \MEM_reg[0][4]  ( .D(n146), .SI(\MEM[0][3] ), .SE(n184), .CK(W_CLK), .RN(n164), .Q(\MEM[0][4] ) );
  SDFFRQX2M \MEM_reg[0][3]  ( .D(n145), .SI(\MEM[0][2] ), .SE(n187), .CK(W_CLK), .RN(n164), .Q(\MEM[0][3] ) );
  SDFFRQX2M \MEM_reg[0][2]  ( .D(n144), .SI(\MEM[0][1] ), .SE(n186), .CK(W_CLK), .RN(n164), .Q(\MEM[0][2] ) );
  SDFFRQX2M \MEM_reg[0][1]  ( .D(n143), .SI(\MEM[0][0] ), .SE(n185), .CK(W_CLK), .RN(n164), .Q(\MEM[0][1] ) );
  SDFFRQX2M \MEM_reg[0][0]  ( .D(n142), .SI(test_si1), .SE(n184), .CK(W_CLK), 
        .RN(n164), .Q(\MEM[0][0] ) );
  SDFFRQX2M \MEM_reg[4][7]  ( .D(n117), .SI(\MEM[4][6] ), .SE(n187), .CK(W_CLK), .RN(n166), .Q(\MEM[4][7] ) );
  SDFFRQX2M \MEM_reg[4][6]  ( .D(n116), .SI(\MEM[4][5] ), .SE(n186), .CK(W_CLK), .RN(n166), .Q(\MEM[4][6] ) );
  SDFFRQX2M \MEM_reg[4][5]  ( .D(n115), .SI(\MEM[4][4] ), .SE(n185), .CK(W_CLK), .RN(n166), .Q(\MEM[4][5] ) );
  SDFFRQX2M \MEM_reg[4][4]  ( .D(n114), .SI(\MEM[4][3] ), .SE(n184), .CK(W_CLK), .RN(n166), .Q(\MEM[4][4] ) );
  SDFFRQX2M \MEM_reg[4][3]  ( .D(n113), .SI(\MEM[4][2] ), .SE(n187), .CK(W_CLK), .RN(n167), .Q(\MEM[4][3] ) );
  SDFFRQX2M \MEM_reg[4][2]  ( .D(n112), .SI(\MEM[4][1] ), .SE(n186), .CK(W_CLK), .RN(n167), .Q(\MEM[4][2] ) );
  SDFFRQX2M \MEM_reg[4][1]  ( .D(n111), .SI(\MEM[4][0] ), .SE(n185), .CK(W_CLK), .RN(n167), .Q(\MEM[4][1] ) );
  SDFFRQX2M \MEM_reg[4][0]  ( .D(n110), .SI(\MEM[3][7] ), .SE(n184), .CK(W_CLK), .RN(n167), .Q(\MEM[4][0] ) );
  BUFX2M U66 ( .A(n83), .Y(n158) );
  BUFX2M U67 ( .A(n84), .Y(n157) );
  BUFX2M U68 ( .A(n81), .Y(n159) );
  BUFX2M U69 ( .A(n77), .Y(n161) );
  BUFX2M U70 ( .A(n78), .Y(n160) );
  BUFX2M U71 ( .A(n163), .Y(n168) );
  BUFX2M U72 ( .A(n163), .Y(n167) );
  BUFX2M U73 ( .A(n162), .Y(n166) );
  BUFX2M U74 ( .A(n162), .Y(n165) );
  BUFX2M U75 ( .A(n162), .Y(n164) );
  BUFX2M U76 ( .A(n163), .Y(n169) );
  BUFX2M U77 ( .A(W_RST), .Y(n163) );
  BUFX2M U78 ( .A(W_RST), .Y(n162) );
  NAND3X2M U79 ( .A(n170), .B(n171), .C(n82), .Y(n85) );
  NAND3X2M U80 ( .A(n170), .B(n171), .C(n76), .Y(n79) );
  NOR2BX2M U81 ( .AN(n80), .B(WR_ADDR[2]), .Y(n82) );
  OAI2BB2X1M U82 ( .B0(n179), .B1(n85), .A0N(\MEM[0][0] ), .A1N(n85), .Y(n142)
         );
  OAI2BB2X1M U83 ( .B0(n178), .B1(n85), .A0N(\MEM[0][1] ), .A1N(n85), .Y(n143)
         );
  OAI2BB2X1M U84 ( .B0(n177), .B1(n85), .A0N(\MEM[0][2] ), .A1N(n85), .Y(n144)
         );
  OAI2BB2X1M U85 ( .B0(n176), .B1(n85), .A0N(\MEM[0][3] ), .A1N(n85), .Y(n145)
         );
  OAI2BB2X1M U86 ( .B0(n175), .B1(n85), .A0N(\MEM[0][4] ), .A1N(n85), .Y(n146)
         );
  OAI2BB2X1M U87 ( .B0(n174), .B1(n85), .A0N(\MEM[0][5] ), .A1N(n85), .Y(n147)
         );
  OAI2BB2X1M U88 ( .B0(n173), .B1(n85), .A0N(\MEM[0][6] ), .A1N(n85), .Y(n148)
         );
  OAI2BB2X1M U89 ( .B0(n172), .B1(n85), .A0N(\MEM[0][7] ), .A1N(n85), .Y(n149)
         );
  NOR2BX2M U90 ( .AN(W_INC), .B(FULL), .Y(n80) );
  NAND3X2M U91 ( .A(WR_ADDR[0]), .B(n76), .C(WR_ADDR[1]), .Y(n75) );
  OAI2BB2X1M U92 ( .B0(n75), .B1(n179), .A0N(\MEM[7][0] ), .A1N(n75), .Y(n86)
         );
  OAI2BB2X1M U93 ( .B0(n75), .B1(n178), .A0N(\MEM[7][1] ), .A1N(n75), .Y(n87)
         );
  OAI2BB2X1M U94 ( .B0(n75), .B1(n177), .A0N(\MEM[7][2] ), .A1N(n75), .Y(n88)
         );
  OAI2BB2X1M U95 ( .B0(n75), .B1(n176), .A0N(\MEM[7][3] ), .A1N(n75), .Y(n89)
         );
  OAI2BB2X1M U96 ( .B0(n75), .B1(n175), .A0N(\MEM[7][4] ), .A1N(n75), .Y(n90)
         );
  OAI2BB2X1M U97 ( .B0(n75), .B1(n174), .A0N(\MEM[7][5] ), .A1N(n75), .Y(n91)
         );
  OAI2BB2X1M U98 ( .B0(n75), .B1(n173), .A0N(\MEM[7][6] ), .A1N(n75), .Y(n92)
         );
  OAI2BB2X1M U99 ( .B0(n75), .B1(n172), .A0N(\MEM[7][7] ), .A1N(n75), .Y(n93)
         );
  OAI2BB2X1M U100 ( .B0(n179), .B1(n79), .A0N(\MEM[4][0] ), .A1N(n79), .Y(n110) );
  OAI2BB2X1M U101 ( .B0(n178), .B1(n79), .A0N(\MEM[4][1] ), .A1N(n79), .Y(n111) );
  OAI2BB2X1M U102 ( .B0(n177), .B1(n79), .A0N(\MEM[4][2] ), .A1N(n79), .Y(n112) );
  OAI2BB2X1M U103 ( .B0(n176), .B1(n79), .A0N(\MEM[4][3] ), .A1N(n79), .Y(n113) );
  OAI2BB2X1M U104 ( .B0(n175), .B1(n79), .A0N(\MEM[4][4] ), .A1N(n79), .Y(n114) );
  OAI2BB2X1M U105 ( .B0(n174), .B1(n79), .A0N(\MEM[4][5] ), .A1N(n79), .Y(n115) );
  OAI2BB2X1M U106 ( .B0(n173), .B1(n79), .A0N(\MEM[4][6] ), .A1N(n79), .Y(n116) );
  OAI2BB2X1M U107 ( .B0(n172), .B1(n79), .A0N(\MEM[4][7] ), .A1N(n79), .Y(n117) );
  BUFX4M U108 ( .A(N10), .Y(n156) );
  OAI2BB2X1M U109 ( .B0(n179), .B1(n161), .A0N(\MEM[6][0] ), .A1N(n161), .Y(
        n94) );
  OAI2BB2X1M U110 ( .B0(n178), .B1(n161), .A0N(\MEM[6][1] ), .A1N(n161), .Y(
        n95) );
  OAI2BB2X1M U111 ( .B0(n177), .B1(n161), .A0N(\MEM[6][2] ), .A1N(n161), .Y(
        n96) );
  OAI2BB2X1M U112 ( .B0(n176), .B1(n161), .A0N(\MEM[6][3] ), .A1N(n161), .Y(
        n97) );
  OAI2BB2X1M U113 ( .B0(n175), .B1(n161), .A0N(\MEM[6][4] ), .A1N(n161), .Y(
        n98) );
  OAI2BB2X1M U114 ( .B0(n174), .B1(n161), .A0N(\MEM[6][5] ), .A1N(n161), .Y(
        n99) );
  OAI2BB2X1M U115 ( .B0(n173), .B1(n161), .A0N(\MEM[6][6] ), .A1N(n161), .Y(
        n100) );
  OAI2BB2X1M U116 ( .B0(n172), .B1(n161), .A0N(\MEM[6][7] ), .A1N(n161), .Y(
        n101) );
  OAI2BB2X1M U117 ( .B0(n179), .B1(n160), .A0N(\MEM[5][0] ), .A1N(n160), .Y(
        n102) );
  OAI2BB2X1M U118 ( .B0(n178), .B1(n160), .A0N(\MEM[5][1] ), .A1N(n160), .Y(
        n103) );
  OAI2BB2X1M U119 ( .B0(n177), .B1(n160), .A0N(\MEM[5][2] ), .A1N(n160), .Y(
        n104) );
  OAI2BB2X1M U120 ( .B0(n176), .B1(n160), .A0N(\MEM[5][3] ), .A1N(n160), .Y(
        n105) );
  OAI2BB2X1M U121 ( .B0(n175), .B1(n160), .A0N(\MEM[5][4] ), .A1N(n160), .Y(
        n106) );
  OAI2BB2X1M U122 ( .B0(n174), .B1(n160), .A0N(\MEM[5][5] ), .A1N(n160), .Y(
        n107) );
  OAI2BB2X1M U123 ( .B0(n173), .B1(n160), .A0N(\MEM[5][6] ), .A1N(n160), .Y(
        n108) );
  OAI2BB2X1M U124 ( .B0(n172), .B1(n160), .A0N(\MEM[5][7] ), .A1N(n160), .Y(
        n109) );
  OAI2BB2X1M U125 ( .B0(n179), .B1(n159), .A0N(\MEM[3][0] ), .A1N(n159), .Y(
        n118) );
  OAI2BB2X1M U126 ( .B0(n178), .B1(n159), .A0N(\MEM[3][1] ), .A1N(n159), .Y(
        n119) );
  OAI2BB2X1M U127 ( .B0(n177), .B1(n159), .A0N(\MEM[3][2] ), .A1N(n159), .Y(
        n120) );
  OAI2BB2X1M U128 ( .B0(n176), .B1(n159), .A0N(\MEM[3][3] ), .A1N(n159), .Y(
        n121) );
  OAI2BB2X1M U129 ( .B0(n175), .B1(n159), .A0N(\MEM[3][4] ), .A1N(n159), .Y(
        n122) );
  OAI2BB2X1M U130 ( .B0(n174), .B1(n159), .A0N(\MEM[3][5] ), .A1N(n159), .Y(
        n123) );
  OAI2BB2X1M U131 ( .B0(n173), .B1(n159), .A0N(\MEM[3][6] ), .A1N(n159), .Y(
        n124) );
  OAI2BB2X1M U132 ( .B0(n172), .B1(n159), .A0N(\MEM[3][7] ), .A1N(n159), .Y(
        n125) );
  OAI2BB2X1M U133 ( .B0(n179), .B1(n158), .A0N(\MEM[2][0] ), .A1N(n158), .Y(
        n126) );
  OAI2BB2X1M U134 ( .B0(n178), .B1(n158), .A0N(\MEM[2][1] ), .A1N(n158), .Y(
        n127) );
  OAI2BB2X1M U135 ( .B0(n177), .B1(n158), .A0N(\MEM[2][2] ), .A1N(n158), .Y(
        n128) );
  OAI2BB2X1M U136 ( .B0(n176), .B1(n158), .A0N(\MEM[2][3] ), .A1N(n158), .Y(
        n129) );
  OAI2BB2X1M U137 ( .B0(n175), .B1(n158), .A0N(\MEM[2][4] ), .A1N(n158), .Y(
        n130) );
  OAI2BB2X1M U138 ( .B0(n174), .B1(n158), .A0N(\MEM[2][5] ), .A1N(n158), .Y(
        n131) );
  OAI2BB2X1M U139 ( .B0(n173), .B1(n158), .A0N(\MEM[2][6] ), .A1N(n158), .Y(
        n132) );
  OAI2BB2X1M U140 ( .B0(n172), .B1(n158), .A0N(\MEM[2][7] ), .A1N(n158), .Y(
        n133) );
  OAI2BB2X1M U141 ( .B0(n179), .B1(n157), .A0N(\MEM[1][0] ), .A1N(n157), .Y(
        n134) );
  OAI2BB2X1M U142 ( .B0(n178), .B1(n157), .A0N(\MEM[1][1] ), .A1N(n157), .Y(
        n135) );
  OAI2BB2X1M U143 ( .B0(n177), .B1(n157), .A0N(\MEM[1][2] ), .A1N(n157), .Y(
        n136) );
  OAI2BB2X1M U144 ( .B0(n176), .B1(n157), .A0N(\MEM[1][3] ), .A1N(n157), .Y(
        n137) );
  OAI2BB2X1M U145 ( .B0(n175), .B1(n157), .A0N(\MEM[1][4] ), .A1N(n157), .Y(
        n138) );
  OAI2BB2X1M U146 ( .B0(n174), .B1(n157), .A0N(\MEM[1][5] ), .A1N(n157), .Y(
        n139) );
  OAI2BB2X1M U147 ( .B0(n173), .B1(n157), .A0N(\MEM[1][6] ), .A1N(n157), .Y(
        n140) );
  OAI2BB2X1M U148 ( .B0(n172), .B1(n157), .A0N(\MEM[1][7] ), .A1N(n157), .Y(
        n141) );
  AND2X2M U149 ( .A(WR_ADDR[2]), .B(n80), .Y(n76) );
  NAND3X2M U150 ( .A(n76), .B(n170), .C(WR_ADDR[1]), .Y(n77) );
  NAND3X2M U151 ( .A(WR_ADDR[1]), .B(WR_ADDR[0]), .C(n82), .Y(n81) );
  NAND3X2M U152 ( .A(WR_ADDR[1]), .B(n170), .C(n82), .Y(n83) );
  NAND3X2M U153 ( .A(WR_ADDR[0]), .B(n171), .C(n82), .Y(n84) );
  NAND3X2M U154 ( .A(n76), .B(n171), .C(WR_ADDR[0]), .Y(n78) );
  MX2X2M U155 ( .A(n66), .B(n65), .S0(N12), .Y(RD_DATA[0]) );
  MX4X1M U156 ( .A(\MEM[4][0] ), .B(\MEM[5][0] ), .C(\MEM[6][0] ), .D(
        \MEM[7][0] ), .S0(n156), .S1(N11), .Y(n65) );
  MX4X1M U157 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(n156), .S1(N11), .Y(n66) );
  MX2X2M U158 ( .A(n68), .B(n67), .S0(N12), .Y(RD_DATA[1]) );
  MX4X1M U159 ( .A(\MEM[4][1] ), .B(\MEM[5][1] ), .C(\MEM[6][1] ), .D(
        \MEM[7][1] ), .S0(n156), .S1(N11), .Y(n67) );
  MX4X1M U160 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(n156), .S1(N11), .Y(n68) );
  MX2X2M U161 ( .A(n70), .B(n69), .S0(N12), .Y(RD_DATA[2]) );
  MX4X1M U162 ( .A(\MEM[4][2] ), .B(\MEM[5][2] ), .C(\MEM[6][2] ), .D(
        \MEM[7][2] ), .S0(n156), .S1(N11), .Y(n69) );
  MX4X1M U163 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(n156), .S1(N11), .Y(n70) );
  MX2X2M U164 ( .A(n72), .B(n71), .S0(N12), .Y(RD_DATA[3]) );
  MX4X1M U165 ( .A(\MEM[4][3] ), .B(\MEM[5][3] ), .C(\MEM[6][3] ), .D(
        \MEM[7][3] ), .S0(n156), .S1(N11), .Y(n71) );
  MX4X1M U166 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(n156), .S1(N11), .Y(n72) );
  MX2X2M U167 ( .A(n74), .B(n73), .S0(N12), .Y(RD_DATA[4]) );
  MX4X1M U168 ( .A(\MEM[4][4] ), .B(\MEM[5][4] ), .C(\MEM[6][4] ), .D(
        \MEM[7][4] ), .S0(n156), .S1(N11), .Y(n73) );
  MX4X1M U169 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(n156), .S1(N11), .Y(n74) );
  MX2X2M U170 ( .A(n151), .B(n150), .S0(N12), .Y(RD_DATA[5]) );
  MX4X1M U171 ( .A(\MEM[4][5] ), .B(\MEM[5][5] ), .C(\MEM[6][5] ), .D(
        \MEM[7][5] ), .S0(n156), .S1(N11), .Y(n150) );
  MX4X1M U172 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(n156), .S1(N11), .Y(n151) );
  MX2X2M U173 ( .A(n153), .B(n152), .S0(N12), .Y(RD_DATA[6]) );
  MX4X1M U174 ( .A(\MEM[4][6] ), .B(\MEM[5][6] ), .C(\MEM[6][6] ), .D(
        \MEM[7][6] ), .S0(n156), .S1(N11), .Y(n152) );
  MX4X1M U175 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(n156), .S1(N11), .Y(n153) );
  MX2X2M U176 ( .A(n155), .B(n154), .S0(N12), .Y(RD_DATA[7]) );
  MX4X1M U177 ( .A(\MEM[4][7] ), .B(\MEM[5][7] ), .C(\MEM[6][7] ), .D(
        \MEM[7][7] ), .S0(n156), .S1(N11), .Y(n154) );
  MX4X1M U178 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(n156), .S1(N11), .Y(n155) );
  INVX2M U179 ( .A(WR_ADDR[1]), .Y(n171) );
  INVX2M U180 ( .A(WR_ADDR[0]), .Y(n170) );
  INVX2M U181 ( .A(WR_DATA[0]), .Y(n179) );
  INVX2M U182 ( .A(WR_DATA[1]), .Y(n178) );
  INVX2M U183 ( .A(WR_DATA[2]), .Y(n177) );
  INVX2M U184 ( .A(WR_DATA[3]), .Y(n176) );
  INVX2M U185 ( .A(WR_DATA[4]), .Y(n175) );
  INVX2M U186 ( .A(WR_DATA[5]), .Y(n174) );
  INVX2M U187 ( .A(WR_DATA[6]), .Y(n173) );
  INVX2M U188 ( .A(WR_DATA[7]), .Y(n172) );
  INVXLM U189 ( .A(test_se), .Y(n183) );
  INVXLM U190 ( .A(n183), .Y(n184) );
  INVXLM U191 ( .A(n183), .Y(n185) );
  INVXLM U192 ( .A(n183), .Y(n186) );
  INVXLM U193 ( .A(n183), .Y(n187) );
endmodule


module FIFO_WR_PTR_WIDTH4_test_1 ( W_INC, W_RST, W_CLK, wq2_ptr, Wptr, WR_ADDR, 
        FULL, test_si, test_se );
  input [3:0] wq2_ptr;
  output [3:0] Wptr;
  output [2:0] WR_ADDR;
  input W_INC, W_RST, W_CLK, test_si, test_se;
  output FULL;
  wire   n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n5, n6, n7, n8;

  SDFFRQX2M \Wbin_reg[2]  ( .D(n23), .SI(WR_ADDR[1]), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(WR_ADDR[2]) );
  SDFFRQX2M \Wbin_reg[0]  ( .D(n25), .SI(test_si), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(WR_ADDR[0]) );
  SDFFRQX2M \Wbin_reg[1]  ( .D(n24), .SI(WR_ADDR[0]), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(WR_ADDR[1]) );
  OAI221X1M U7 ( .A0(n13), .A1(n9), .B0(n6), .B1(n8), .C0(n11), .Y(n20) );
  INVX2M U8 ( .A(n13), .Y(n6) );
  INVX2M U9 ( .A(n15), .Y(FULL) );
  CLKXOR2X2M U10 ( .A(n13), .B(n7), .Y(n21) );
  OAI221X1M U11 ( .A0(n9), .A1(n5), .B0(n10), .B1(n8), .C0(n11), .Y(n22) );
  INVX2M U12 ( .A(n10), .Y(n5) );
  NOR2X2M U13 ( .A(n12), .B(n13), .Y(n10) );
  NAND2X2M U14 ( .A(n11), .B(n9), .Y(Wptr[2]) );
  NAND2X2M U15 ( .A(WR_ADDR[1]), .B(WR_ADDR[0]), .Y(n13) );
  XOR3XLM U16 ( .A(wq2_ptr[2]), .B(n21), .C(n20), .Y(n17) );
  NAND4X2M U17 ( .A(n16), .B(n17), .C(n18), .D(n19), .Y(n15) );
  XOR3XLM U18 ( .A(wq2_ptr[0]), .B(WR_ADDR[0]), .C(Wptr[0]), .Y(n19) );
  CLKXOR2X2M U19 ( .A(n20), .B(wq2_ptr[3]), .Y(n18) );
  XNOR3X2M U20 ( .A(wq2_ptr[1]), .B(Wptr[0]), .C(n21), .Y(n16) );
  NAND2X2M U21 ( .A(WR_ADDR[2]), .B(n8), .Y(n9) );
  NAND2X2M U22 ( .A(Wptr[3]), .B(n7), .Y(n11) );
  INVX2M U23 ( .A(WR_ADDR[2]), .Y(n7) );
  CLKXOR2X2M U25 ( .A(WR_ADDR[0]), .B(WR_ADDR[1]), .Y(Wptr[0]) );
  XNOR2X2M U26 ( .A(WR_ADDR[0]), .B(n12), .Y(n25) );
  NAND2X2M U27 ( .A(W_INC), .B(n15), .Y(n12) );
  CLKXOR2X2M U28 ( .A(WR_ADDR[1]), .B(n14), .Y(n24) );
  NOR2BX2M U29 ( .AN(WR_ADDR[0]), .B(n12), .Y(n14) );
  CLKXOR2X2M U30 ( .A(WR_ADDR[2]), .B(n10), .Y(n23) );
  CLKXOR2X2M U31 ( .A(WR_ADDR[2]), .B(WR_ADDR[1]), .Y(Wptr[1]) );
  SDFFRX1M \Wbin_reg[3]  ( .D(n22), .SI(WR_ADDR[2]), .SE(test_se), .CK(W_CLK), 
        .RN(W_RST), .Q(Wptr[3]), .QN(n8) );
endmodule


module FIFO_RD_PTR_WIDTH4_test_1 ( R_INC, R_RST, R_CLK, rq2_ptr, Rptr, RD_ADDR, 
        EMPTY, test_si, test_se );
  input [3:0] rq2_ptr;
  output [3:0] Rptr;
  output [2:0] RD_ADDR;
  input R_INC, R_RST, R_CLK, test_si, test_se;
  output EMPTY;
  wire   n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18;

  SDFFRQX2M \Rbin_reg[3]  ( .D(n15), .SI(RD_ADDR[2]), .SE(test_se), .CK(R_CLK), 
        .RN(R_RST), .Q(Rptr[3]) );
  SDFFRQX2M \Rbin_reg[2]  ( .D(n16), .SI(RD_ADDR[1]), .SE(test_se), .CK(R_CLK), 
        .RN(R_RST), .Q(RD_ADDR[2]) );
  SDFFRQX2M \Rbin_reg[1]  ( .D(n17), .SI(n5), .SE(test_se), .CK(R_CLK), .RN(
        R_RST), .Q(RD_ADDR[1]) );
  SDFFRX1M \Rbin_reg[0]  ( .D(n18), .SI(test_si), .SE(test_se), .CK(R_CLK), 
        .RN(R_RST), .Q(RD_ADDR[0]), .QN(n5) );
  INVX2M U8 ( .A(n10), .Y(EMPTY) );
  XNOR2X2M U9 ( .A(Rptr[1]), .B(rq2_ptr[1]), .Y(n11) );
  XNOR2X2M U10 ( .A(n5), .B(RD_ADDR[1]), .Y(Rptr[0]) );
  NOR2X2M U11 ( .A(n9), .B(n5), .Y(n8) );
  XNOR2X2M U12 ( .A(RD_ADDR[2]), .B(n7), .Y(n16) );
  XNOR2X2M U13 ( .A(Rptr[3]), .B(n6), .Y(n15) );
  NAND2BX2M U14 ( .AN(n7), .B(RD_ADDR[2]), .Y(n6) );
  NAND4X2M U15 ( .A(n11), .B(n12), .C(n13), .D(n14), .Y(n10) );
  XNOR2X2M U16 ( .A(Rptr[3]), .B(rq2_ptr[3]), .Y(n13) );
  XNOR2X2M U17 ( .A(Rptr[2]), .B(rq2_ptr[2]), .Y(n14) );
  XNOR2X2M U18 ( .A(Rptr[0]), .B(rq2_ptr[0]), .Y(n12) );
  NAND2X2M U19 ( .A(n8), .B(RD_ADDR[1]), .Y(n7) );
  NAND2X2M U20 ( .A(R_INC), .B(n10), .Y(n9) );
  CLKXOR2X2M U21 ( .A(RD_ADDR[1]), .B(RD_ADDR[2]), .Y(Rptr[1]) );
  CLKXOR2X2M U22 ( .A(Rptr[3]), .B(RD_ADDR[2]), .Y(Rptr[2]) );
  CLKXOR2X2M U23 ( .A(RD_ADDR[1]), .B(n8), .Y(n17) );
  CLKXOR2X2M U24 ( .A(n5), .B(n9), .Y(n18) );
endmodule


module DF_SYNC_PTR_WIDTH4_test_1 ( in_ptr, CLK, RST, out_ptr, test_so, test_se
 );
  input [3:0] in_ptr;
  output [3:0] out_ptr;
  input CLK, RST, test_se;
  output test_so;

  wire   [3:0] sync_ff1;
  wire   [3:0] sync_ff2;
  assign test_so = sync_ff2[3];

  SDFFRQX2M \out_ptr_reg[1]  ( .D(sync_ff2[1]), .SI(out_ptr[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[1]) );
  SDFFRQX2M \out_ptr_reg[2]  ( .D(sync_ff2[2]), .SI(out_ptr[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[2]) );
  SDFFRQX2M \out_ptr_reg[0]  ( .D(sync_ff2[0]), .SI(in_ptr[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[0]) );
  SDFFRQX2M \out_ptr_reg[3]  ( .D(sync_ff2[3]), .SI(out_ptr[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[3]) );
  SDFFRQX2M \sync_ff1_reg[3]  ( .D(in_ptr[3]), .SI(sync_ff1[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[3]) );
  SDFFRQX2M \sync_ff1_reg[2]  ( .D(in_ptr[2]), .SI(sync_ff1[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[2]) );
  SDFFRQX2M \sync_ff1_reg[1]  ( .D(in_ptr[1]), .SI(sync_ff1[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[1]) );
  SDFFRQX2M \sync_ff1_reg[0]  ( .D(in_ptr[0]), .SI(out_ptr[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[0]) );
  SDFFRQX2M \sync_ff2_reg[3]  ( .D(sync_ff1[3]), .SI(sync_ff2[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[3]) );
  SDFFRQX2M \sync_ff2_reg[2]  ( .D(sync_ff1[2]), .SI(sync_ff2[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[2]) );
  SDFFRQX2M \sync_ff2_reg[1]  ( .D(sync_ff1[1]), .SI(sync_ff2[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[1]) );
  SDFFRQX2M \sync_ff2_reg[0]  ( .D(sync_ff1[0]), .SI(sync_ff1[3]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[0]) );
endmodule


module DF_SYNC_PTR_WIDTH4_test_0 ( in_ptr, CLK, RST, out_ptr, test_si, test_so, 
        test_se );
  input [3:0] in_ptr;
  output [3:0] out_ptr;
  input CLK, RST, test_si, test_se;
  output test_so;

  wire   [3:0] sync_ff1;
  wire   [3:0] sync_ff2;
  assign test_so = sync_ff2[3];

  SDFFRQX2M \out_ptr_reg[3]  ( .D(sync_ff2[3]), .SI(out_ptr[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[3]) );
  SDFFRQX2M \out_ptr_reg[2]  ( .D(sync_ff2[2]), .SI(out_ptr[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[2]) );
  SDFFRQX2M \out_ptr_reg[1]  ( .D(sync_ff2[1]), .SI(out_ptr[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[1]) );
  SDFFRQX2M \out_ptr_reg[0]  ( .D(sync_ff2[0]), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(out_ptr[0]) );
  SDFFRQX2M \sync_ff1_reg[3]  ( .D(in_ptr[3]), .SI(sync_ff1[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[3]) );
  SDFFRQX2M \sync_ff1_reg[2]  ( .D(in_ptr[2]), .SI(sync_ff1[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[2]) );
  SDFFRQX2M \sync_ff1_reg[1]  ( .D(in_ptr[1]), .SI(sync_ff1[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[1]) );
  SDFFRQX2M \sync_ff1_reg[0]  ( .D(in_ptr[0]), .SI(out_ptr[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_ff1[0]) );
  SDFFRQX2M \sync_ff2_reg[3]  ( .D(sync_ff1[3]), .SI(sync_ff2[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[3]) );
  SDFFRQX2M \sync_ff2_reg[2]  ( .D(sync_ff1[2]), .SI(sync_ff2[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[2]) );
  SDFFRQX2M \sync_ff2_reg[1]  ( .D(sync_ff1[1]), .SI(sync_ff2[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[1]) );
  SDFFRQX2M \sync_ff2_reg[0]  ( .D(sync_ff1[0]), .SI(sync_ff1[3]), .SE(test_se), .CK(CLK), .RN(RST), .Q(sync_ff2[0]) );
endmodule


module ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4_test_1 ( W_INC, R_INC, 
        W_CLK, R_CLK, W_RST, R_RST, WR_DATA, RD_DATA, FULL, EMPTY, test_si2, 
        test_si1, test_so2, test_so1, test_se );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_INC, R_INC, W_CLK, R_CLK, W_RST, R_RST, test_si2, test_si1, test_se;
  output FULL, EMPTY, test_so2, test_so1;
  wire   n1, n2, n3, n4, n5, n6, n7;
  wire   [2:0] WR_ADDR;
  wire   [2:0] RD_ADDR;
  wire   [3:0] wq2_ptr;
  wire   [3:0] Wptr;
  wire   [3:0] rq2_ptr;
  wire   [3:0] Rptr;
  assign test_so2 = Wptr[3];

  INVX2M U1 ( .A(n4), .Y(n3) );
  INVX2M U2 ( .A(W_RST), .Y(n4) );
  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(R_RST), .Y(n2) );
  FIFO_MEM_CNTRL_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4_test_1 MEMO ( .WR_DATA(
        WR_DATA), .WR_ADDR(WR_ADDR), .RD_ADDR(RD_ADDR), .W_CLK(W_CLK), .W_INC(
        W_INC), .W_RST(n3), .FULL(FULL), .RD_DATA(RD_DATA), .test_si2(test_si2), .test_si1(test_si1), .test_so2(n7), .test_so1(test_so1), .test_se(test_se)
         );
  FIFO_WR_PTR_WIDTH4_test_1 Write ( .W_INC(W_INC), .W_RST(n3), .W_CLK(W_CLK), 
        .wq2_ptr(wq2_ptr), .Wptr(Wptr), .WR_ADDR(WR_ADDR), .FULL(FULL), 
        .test_si(n5), .test_se(test_se) );
  FIFO_RD_PTR_WIDTH4_test_1 Read ( .R_INC(R_INC), .R_RST(n1), .R_CLK(R_CLK), 
        .rq2_ptr(rq2_ptr), .Rptr(Rptr), .RD_ADDR(RD_ADDR), .EMPTY(EMPTY), 
        .test_si(n6), .test_se(test_se) );
  DF_SYNC_PTR_WIDTH4_test_1 W_dff ( .in_ptr(Rptr), .CLK(W_CLK), .RST(n3), 
        .out_ptr(wq2_ptr), .test_so(n5), .test_se(test_se) );
  DF_SYNC_PTR_WIDTH4_test_0 R_dff ( .in_ptr(Wptr), .CLK(R_CLK), .RST(n1), 
        .out_ptr(rq2_ptr), .test_si(n7), .test_so(n6), .test_se(test_se) );
endmodule


module PULSE_GEN_test_1 ( CLK, RST, LVL_SIG, PULSE_SIG, test_si, test_so, 
        test_se );
  input CLK, RST, LVL_SIG, test_si, test_se;
  output PULSE_SIG, test_so;
  wire   flop2, flop1;
  assign test_so = flop2;

  SDFFRQX2M flop1_reg ( .D(LVL_SIG), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(flop1) );
  SDFFRQX2M flop2_reg ( .D(flop1), .SI(flop1), .SE(test_se), .CK(CLK), .RN(RST), .Q(flop2) );
  NOR2BX2M U5 ( .AN(flop1), .B(flop2), .Y(PULSE_SIG) );
endmodule


module CLK_Divider_DIV_RATIO_WIDTH8_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_Divider_DIV_RATIO_WIDTH8_test_1 ( i_div_ratio, i_ref_clk, i_rst_n, 
        i_clk_en, o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, div_clk_reg, flag, N11, N13, N14, N15, N16, N17, N18, N22, N23,
         N24, N25, N26, N27, N28, N33, N34, N35, N36, N37, N38, N39, N40, N55,
         N56, N57, N58, N59, N60, N61, N62, n29, n30, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n20, n21, n22, n23, n24, n25, n26, n27, n28, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50;
  wire   [7:0] counter;
  assign test_so = flag;
  assign N22 = i_div_ratio[1];
  assign N23 = i_div_ratio[2];
  assign N24 = i_div_ratio[3];
  assign N25 = i_div_ratio[4];
  assign N26 = i_div_ratio[5];
  assign N27 = i_div_ratio[6];
  assign N28 = i_div_ratio[7];

  SDFFRQX2M div_clk_reg_reg ( .D(n29), .SI(counter[7]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(div_clk_reg) );
  SDFFRQX2M flag_reg ( .D(n30), .SI(div_clk_reg), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(flag) );
  SDFFRQX2M \counter_reg[7]  ( .D(N62), .SI(counter[6]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[7]) );
  SDFFRQX2M \counter_reg[0]  ( .D(N55), .SI(test_si), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[0]) );
  SDFFRQX2M \counter_reg[2]  ( .D(N57), .SI(counter[1]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[2]) );
  SDFFRQX2M \counter_reg[6]  ( .D(N61), .SI(counter[5]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[6]) );
  SDFFRQX2M \counter_reg[5]  ( .D(N60), .SI(counter[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[5]) );
  SDFFRQX2M \counter_reg[4]  ( .D(N59), .SI(counter[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[4]) );
  SDFFRQX2M \counter_reg[3]  ( .D(N58), .SI(counter[2]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[3]) );
  SDFFRQX2M \counter_reg[1]  ( .D(N56), .SI(n31), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[1]) );
  NAND4X2M U5 ( .A(n28), .B(n27), .C(n26), .D(n25), .Y(n1) );
  OR2X2M U6 ( .A(N23), .B(N22), .Y(n3) );
  AOI21BX2M U7 ( .A0(N22), .A1(N23), .B0N(n3), .Y(n2) );
  INVX2M U8 ( .A(counter[0]), .Y(n31) );
  MX2X2M U16 ( .A(div_clk_reg), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  OAI211X2M U18 ( .A0(i_div_ratio[0]), .A1(n1), .B0(n34), .C0(n37), .Y(n36) );
  CLKINVX1M U19 ( .A(N22), .Y(N11) );
  OR2X1M U20 ( .A(n3), .B(N24), .Y(n4) );
  OAI2BB1X1M U21 ( .A0N(n3), .A1N(N24), .B0(n4), .Y(N13) );
  OR2X1M U22 ( .A(n4), .B(N25), .Y(n5) );
  OAI2BB1X1M U23 ( .A0N(n4), .A1N(N25), .B0(n5), .Y(N14) );
  OR2X1M U24 ( .A(n5), .B(N26), .Y(n6) );
  OAI2BB1X1M U25 ( .A0N(n5), .A1N(N26), .B0(n6), .Y(N15) );
  XNOR2X1M U26 ( .A(N27), .B(n6), .Y(N16) );
  NOR3X1M U27 ( .A(N27), .B(N28), .C(n6), .Y(N18) );
  OAI21X1M U28 ( .A0(N27), .A1(n6), .B0(N28), .Y(n7) );
  NAND2BX1M U29 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U30 ( .A(N13), .B(counter[2]), .Y(n28) );
  NOR2X1M U31 ( .A(n31), .B(N11), .Y(n8) );
  OAI22X1M U32 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n2), .Y(n27) );
  CLKNAND2X2M U33 ( .A(N11), .B(n31), .Y(n9) );
  AOI22X1M U34 ( .A0(n9), .A1(n2), .B0(n9), .B1(counter[1]), .Y(n20) );
  NOR3X1M U35 ( .A(n20), .B(N18), .C(counter[7]), .Y(n26) );
  CLKXOR2X2M U36 ( .A(N14), .B(counter[3]), .Y(n24) );
  CLKXOR2X2M U37 ( .A(N15), .B(counter[4]), .Y(n23) );
  CLKXOR2X2M U38 ( .A(N16), .B(counter[5]), .Y(n22) );
  CLKXOR2X2M U39 ( .A(N17), .B(counter[6]), .Y(n21) );
  NOR4X1M U40 ( .A(n24), .B(n23), .C(n22), .D(n21), .Y(n25) );
  NOR2X1M U41 ( .A(n32), .B(n33), .Y(n30) );
  CLKXOR2X2M U42 ( .A(n34), .B(flag), .Y(n32) );
  MXI2X1M U43 ( .A(n35), .B(n36), .S0(div_clk_reg), .Y(n29) );
  CLKNAND2X2M U44 ( .A(n37), .B(n36), .Y(n35) );
  NOR2BX1M U45 ( .AN(N40), .B(n36), .Y(N62) );
  NOR2BX1M U46 ( .AN(N39), .B(n36), .Y(N61) );
  NOR2BX1M U47 ( .AN(N38), .B(n36), .Y(N60) );
  NOR2BX1M U48 ( .AN(N37), .B(n36), .Y(N59) );
  NOR2BX1M U49 ( .AN(N36), .B(n36), .Y(N58) );
  NOR2BX1M U50 ( .AN(N35), .B(n36), .Y(N57) );
  NOR2BX1M U51 ( .AN(N34), .B(n36), .Y(N56) );
  NOR2BX1M U52 ( .AN(N33), .B(n36), .Y(N55) );
  CLKNAND2X2M U53 ( .A(n38), .B(i_div_ratio[0]), .Y(n34) );
  MXI2X1M U54 ( .A(n1), .B(n39), .S0(flag), .Y(n38) );
  CLKNAND2X2M U55 ( .A(n40), .B(n41), .Y(n39) );
  NOR4X1M U56 ( .A(counter[7]), .B(n42), .C(n43), .D(n44), .Y(n41) );
  CLKXOR2X2M U57 ( .A(counter[2]), .B(N24), .Y(n44) );
  CLKXOR2X2M U58 ( .A(counter[1]), .B(N23), .Y(n43) );
  CLKXOR2X2M U59 ( .A(counter[0]), .B(N22), .Y(n42) );
  NOR4X1M U60 ( .A(n45), .B(n46), .C(n47), .D(n48), .Y(n40) );
  CLKXOR2X2M U61 ( .A(counter[6]), .B(N28), .Y(n48) );
  CLKXOR2X2M U62 ( .A(counter[5]), .B(N27), .Y(n47) );
  CLKXOR2X2M U63 ( .A(counter[4]), .B(N26), .Y(n46) );
  CLKXOR2X2M U64 ( .A(counter[3]), .B(N25), .Y(n45) );
  CLKNAND2X2M U65 ( .A(i_rst_n), .B(n37), .Y(N0) );
  CLKINVX1M U66 ( .A(n33), .Y(n37) );
  OAI21X1M U67 ( .A0(n49), .A1(n50), .B0(i_clk_en), .Y(n33) );
  OR3X1M U68 ( .A(N23), .B(N24), .C(N22), .Y(n50) );
  OR4X1M U69 ( .A(N25), .B(N26), .C(N27), .D(N28), .Y(n49) );
  CLK_Divider_DIV_RATIO_WIDTH8_0_DW01_inc_0 add_55 ( .A(counter), .SUM({N40, 
        N39, N38, N37, N36, N35, N34, N33}) );
endmodule


module MUX_CLKDIV_DIV_RATIO_WIDTH8 ( prescale, mux_div_ratio );
  input [5:0] prescale;
  output [7:0] mux_div_ratio;
  wire   n5, n6, n7, n8, n9, n14, n15, n16, n17;

  NAND4BX1M U11 ( .AN(prescale[4]), .B(prescale[3]), .C(n15), .D(n14), .Y(n6)
         );
  NAND4BX1M U12 ( .AN(prescale[3]), .B(prescale[4]), .C(n15), .D(n14), .Y(n7)
         );
  NOR3X2M U13 ( .A(n7), .B(prescale[1]), .C(prescale[0]), .Y(mux_div_ratio[1])
         );
  NOR3X2M U14 ( .A(n6), .B(prescale[1]), .C(prescale[0]), .Y(mux_div_ratio[2])
         );
  NOR4X1M U15 ( .A(n5), .B(prescale[3]), .C(prescale[5]), .D(prescale[4]), .Y(
        mux_div_ratio[3]) );
  NAND3X2M U16 ( .A(n17), .B(n16), .C(prescale[2]), .Y(n5) );
  INVX2M U17 ( .A(prescale[2]), .Y(n15) );
  INVX2M U18 ( .A(prescale[1]), .Y(n16) );
  INVX2M U19 ( .A(prescale[5]), .Y(n14) );
  INVX2M U20 ( .A(prescale[0]), .Y(n17) );
  OAI211X2M U21 ( .A0(n8), .A1(n9), .B0(n17), .C0(n16), .Y(mux_div_ratio[0])
         );
  NOR4X1M U22 ( .A(prescale[5]), .B(prescale[4]), .C(prescale[3]), .D(n15), 
        .Y(n8) );
  NAND2X2M U23 ( .A(n7), .B(n6), .Y(n9) );
  INVX2M U3 ( .A(1'b1), .Y(mux_div_ratio[4]) );
  INVX2M U5 ( .A(1'b1), .Y(mux_div_ratio[5]) );
  INVX2M U7 ( .A(1'b1), .Y(mux_div_ratio[6]) );
  INVX2M U9 ( .A(1'b1), .Y(mux_div_ratio[7]) );
endmodule


module CLK_Divider_DIV_RATIO_WIDTH8_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_Divider_DIV_RATIO_WIDTH8_test_0 ( i_div_ratio, i_ref_clk, i_rst_n, 
        i_clk_en, o_div_clk, test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, div_clk_reg, flag, N11, N13, N14, N15, N16, N17, N18, N22, N23,
         N24, N25, N26, N27, N28, N33, N34, N35, N36, N37, N38, N39, N40, N55,
         N56, N57, N58, N59, N60, N61, N62, n1, n2, n3, n4, n5, n6, n7, n8, n9,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52;
  wire   [7:0] counter;
  assign test_so = flag;
  assign N22 = i_div_ratio[1];
  assign N23 = i_div_ratio[2];
  assign N24 = i_div_ratio[3];
  assign N25 = i_div_ratio[4];
  assign N26 = i_div_ratio[5];
  assign N27 = i_div_ratio[6];
  assign N28 = i_div_ratio[7];

  SDFFRQX2M div_clk_reg_reg ( .D(n52), .SI(counter[7]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(div_clk_reg) );
  SDFFRQX2M flag_reg ( .D(n51), .SI(div_clk_reg), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(flag) );
  SDFFRQX2M \counter_reg[7]  ( .D(N62), .SI(counter[6]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[7]) );
  SDFFRQX2M \counter_reg[0]  ( .D(N55), .SI(test_si), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[0]) );
  SDFFRQX2M \counter_reg[2]  ( .D(N57), .SI(counter[1]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[2]) );
  SDFFRQX2M \counter_reg[6]  ( .D(N61), .SI(counter[5]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[6]) );
  SDFFRQX2M \counter_reg[5]  ( .D(N60), .SI(counter[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[5]) );
  SDFFRQX2M \counter_reg[4]  ( .D(N59), .SI(counter[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[4]) );
  SDFFRQX2M \counter_reg[3]  ( .D(N58), .SI(counter[2]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(counter[3]) );
  SDFFRQX2M \counter_reg[1]  ( .D(N56), .SI(n31), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(counter[1]) );
  NAND4X2M U5 ( .A(n28), .B(n27), .C(n26), .D(n25), .Y(n1) );
  OR2X2M U6 ( .A(N23), .B(N22), .Y(n3) );
  AOI21BX2M U7 ( .A0(N22), .A1(N23), .B0N(n3), .Y(n2) );
  INVX2M U8 ( .A(counter[0]), .Y(n31) );
  MX2X2M U16 ( .A(div_clk_reg), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  OAI211X2M U18 ( .A0(i_div_ratio[0]), .A1(n1), .B0(n34), .C0(n37), .Y(n36) );
  CLKINVX1M U19 ( .A(N22), .Y(N11) );
  OR2X1M U20 ( .A(n3), .B(N24), .Y(n4) );
  OAI2BB1X1M U21 ( .A0N(n3), .A1N(N24), .B0(n4), .Y(N13) );
  OR2X1M U22 ( .A(n4), .B(N25), .Y(n5) );
  OAI2BB1X1M U23 ( .A0N(n4), .A1N(N25), .B0(n5), .Y(N14) );
  OR2X1M U24 ( .A(n5), .B(N26), .Y(n6) );
  OAI2BB1X1M U25 ( .A0N(n5), .A1N(N26), .B0(n6), .Y(N15) );
  XNOR2X1M U26 ( .A(N27), .B(n6), .Y(N16) );
  NOR3X1M U27 ( .A(N27), .B(N28), .C(n6), .Y(N18) );
  OAI21X1M U28 ( .A0(N27), .A1(n6), .B0(N28), .Y(n7) );
  NAND2BX1M U29 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U30 ( .A(N13), .B(counter[2]), .Y(n28) );
  NOR2X1M U31 ( .A(n31), .B(N11), .Y(n8) );
  OAI22X1M U32 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n2), .Y(n27) );
  CLKNAND2X2M U33 ( .A(N11), .B(n31), .Y(n9) );
  AOI22X1M U34 ( .A0(n9), .A1(n2), .B0(n9), .B1(counter[1]), .Y(n20) );
  NOR3X1M U35 ( .A(n20), .B(N18), .C(counter[7]), .Y(n26) );
  CLKXOR2X2M U36 ( .A(N14), .B(counter[3]), .Y(n24) );
  CLKXOR2X2M U37 ( .A(N15), .B(counter[4]), .Y(n23) );
  CLKXOR2X2M U38 ( .A(N16), .B(counter[5]), .Y(n22) );
  CLKXOR2X2M U39 ( .A(N17), .B(counter[6]), .Y(n21) );
  NOR4X1M U40 ( .A(n24), .B(n23), .C(n22), .D(n21), .Y(n25) );
  NOR2X1M U41 ( .A(n32), .B(n33), .Y(n51) );
  CLKXOR2X2M U42 ( .A(n34), .B(flag), .Y(n32) );
  MXI2X1M U43 ( .A(n35), .B(n36), .S0(div_clk_reg), .Y(n52) );
  CLKNAND2X2M U44 ( .A(n37), .B(n36), .Y(n35) );
  NOR2BX1M U45 ( .AN(N40), .B(n36), .Y(N62) );
  NOR2BX1M U46 ( .AN(N39), .B(n36), .Y(N61) );
  NOR2BX1M U47 ( .AN(N38), .B(n36), .Y(N60) );
  NOR2BX1M U48 ( .AN(N37), .B(n36), .Y(N59) );
  NOR2BX1M U49 ( .AN(N36), .B(n36), .Y(N58) );
  NOR2BX1M U50 ( .AN(N35), .B(n36), .Y(N57) );
  NOR2BX1M U51 ( .AN(N34), .B(n36), .Y(N56) );
  NOR2BX1M U52 ( .AN(N33), .B(n36), .Y(N55) );
  CLKNAND2X2M U53 ( .A(n38), .B(i_div_ratio[0]), .Y(n34) );
  MXI2X1M U54 ( .A(n1), .B(n39), .S0(flag), .Y(n38) );
  CLKNAND2X2M U55 ( .A(n40), .B(n41), .Y(n39) );
  NOR4X1M U56 ( .A(counter[7]), .B(n42), .C(n43), .D(n44), .Y(n41) );
  CLKXOR2X2M U57 ( .A(counter[2]), .B(N24), .Y(n44) );
  CLKXOR2X2M U58 ( .A(counter[1]), .B(N23), .Y(n43) );
  CLKXOR2X2M U59 ( .A(counter[0]), .B(N22), .Y(n42) );
  NOR4X1M U60 ( .A(n45), .B(n46), .C(n47), .D(n48), .Y(n40) );
  CLKXOR2X2M U61 ( .A(counter[6]), .B(N28), .Y(n48) );
  CLKXOR2X2M U62 ( .A(counter[5]), .B(N27), .Y(n47) );
  CLKXOR2X2M U63 ( .A(counter[4]), .B(N26), .Y(n46) );
  CLKXOR2X2M U64 ( .A(counter[3]), .B(N25), .Y(n45) );
  CLKNAND2X2M U65 ( .A(i_rst_n), .B(n37), .Y(N0) );
  CLKINVX1M U66 ( .A(n33), .Y(n37) );
  OAI21X1M U67 ( .A0(n49), .A1(n50), .B0(i_clk_en), .Y(n33) );
  OR3X1M U68 ( .A(N23), .B(N24), .C(N22), .Y(n50) );
  OR4X1M U69 ( .A(N25), .B(N26), .C(N27), .D(N28), .Y(n49) );
  CLK_Divider_DIV_RATIO_WIDTH8_1_DW01_inc_0 add_55 ( .A(counter), .SUM({N40, 
        N39, N38, N37, N36, N35, N34, N33}) );
endmodule


module UART_TX_serializer_DATA_WIDTH8_test_1 ( P_DATA, CLK, RST, Ser_EN, 
        DATA_VALID, busy, Ser_Data, Ser_Done, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input CLK, RST, Ser_EN, DATA_VALID, busy, test_si, test_se;
  output Ser_Data, Ser_Done, test_so;
  wire   N26, N27, N37, N38, n16, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n2, n17,
         n18, n19, n41, n44, n45;
  wire   [7:0] data_reg;
  wire   [2:0] out_count;
  assign test_so = out_count[2];

  SDFFRQX2M Ser_Data_reg ( .D(N27), .SI(test_si), .SE(n45), .CK(CLK), .RN(RST), 
        .Q(Ser_Data) );
  SDFFRQX2M \data_reg_reg[7]  ( .D(n40), .SI(data_reg[6]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[7]) );
  SDFFRQX2M \data_reg_reg[6]  ( .D(n33), .SI(data_reg[5]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[6]) );
  SDFFRQX2M \data_reg_reg[5]  ( .D(n34), .SI(data_reg[4]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[5]) );
  SDFFRQX2M \data_reg_reg[4]  ( .D(n35), .SI(data_reg[3]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[4]) );
  SDFFRQX2M \data_reg_reg[3]  ( .D(n36), .SI(data_reg[2]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[3]) );
  SDFFRQX2M \data_reg_reg[2]  ( .D(n37), .SI(data_reg[1]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(data_reg[2]) );
  SDFFRQX2M \data_reg_reg[1]  ( .D(n38), .SI(n41), .SE(n45), .CK(CLK), .RN(RST), .Q(data_reg[1]) );
  SDFFRQX2M Ser_Done_reg ( .D(N26), .SI(Ser_Data), .SE(n45), .CK(CLK), .RN(RST), .Q(Ser_Done) );
  SDFFRQX2M \out_count_reg[2]  ( .D(n18), .SI(out_count[1]), .SE(n45), .CK(CLK), .RN(RST), .Q(out_count[2]) );
  SDFFRQX2M \out_count_reg[1]  ( .D(N38), .SI(out_count[0]), .SE(n45), .CK(CLK), .RN(RST), .Q(out_count[1]) );
  SDFFRQX2M \out_count_reg[0]  ( .D(N37), .SI(data_reg[7]), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(out_count[0]) );
  SDFFRX1M \data_reg_reg[0]  ( .D(n39), .SI(Ser_Done), .SE(n45), .CK(CLK), 
        .RN(RST), .Q(n41), .QN(n16) );
  NOR2BX2M U17 ( .AN(n2), .B(n19), .Y(n22) );
  INVX2M U18 ( .A(n29), .Y(n19) );
  INVX2M U19 ( .A(Ser_EN), .Y(n17) );
  NAND2X2M U20 ( .A(Ser_EN), .B(n32), .Y(n29) );
  BUFX2M U21 ( .A(n20), .Y(n2) );
  OAI2B1X2M U22 ( .A1N(DATA_VALID), .A0(busy), .B0(n29), .Y(n20) );
  NOR2X2M U23 ( .A(n17), .B(n32), .Y(N26) );
  OAI2B1X2M U24 ( .A1N(data_reg[1]), .A0(n2), .B0(n27), .Y(n38) );
  AOI22X1M U25 ( .A0(data_reg[2]), .A1(n19), .B0(P_DATA[1]), .B1(n22), .Y(n27)
         );
  OAI2B1X2M U26 ( .A1N(data_reg[2]), .A0(n2), .B0(n26), .Y(n37) );
  AOI22X1M U27 ( .A0(data_reg[3]), .A1(n19), .B0(P_DATA[2]), .B1(n22), .Y(n26)
         );
  OAI2B1X2M U28 ( .A1N(data_reg[3]), .A0(n2), .B0(n25), .Y(n36) );
  AOI22X1M U29 ( .A0(data_reg[4]), .A1(n19), .B0(P_DATA[3]), .B1(n22), .Y(n25)
         );
  OAI2B1X2M U30 ( .A1N(data_reg[4]), .A0(n2), .B0(n24), .Y(n35) );
  AOI22X1M U31 ( .A0(data_reg[5]), .A1(n19), .B0(P_DATA[4]), .B1(n22), .Y(n24)
         );
  OAI2B1X2M U32 ( .A1N(data_reg[5]), .A0(n2), .B0(n23), .Y(n34) );
  AOI22X1M U33 ( .A0(data_reg[6]), .A1(n19), .B0(P_DATA[5]), .B1(n22), .Y(n23)
         );
  OAI2B1X2M U34 ( .A1N(data_reg[6]), .A0(n2), .B0(n21), .Y(n33) );
  AOI22X1M U35 ( .A0(data_reg[7]), .A1(n19), .B0(P_DATA[6]), .B1(n22), .Y(n21)
         );
  OAI21X2M U36 ( .A0(n2), .A1(n16), .B0(n28), .Y(n39) );
  AOI22X1M U37 ( .A0(data_reg[1]), .A1(n19), .B0(P_DATA[0]), .B1(n22), .Y(n28)
         );
  AO2B2X2M U38 ( .B0(P_DATA[7]), .B1(n22), .A0(data_reg[7]), .A1N(n2), .Y(n40)
         );
  NAND3X2M U39 ( .A(out_count[1]), .B(out_count[0]), .C(out_count[2]), .Y(n32)
         );
  NOR2X2M U40 ( .A(n31), .B(n29), .Y(N38) );
  XNOR2X2M U41 ( .A(out_count[1]), .B(out_count[0]), .Y(n31) );
  NOR2X2M U42 ( .A(out_count[0]), .B(n29), .Y(N37) );
  NOR2X2M U43 ( .A(n17), .B(n16), .Y(N27) );
  INVX2M U44 ( .A(n30), .Y(n18) );
  AOI32X1M U45 ( .A0(n19), .A1(out_count[0]), .A2(out_count[1]), .B0(
        out_count[2]), .B1(n19), .Y(n30) );
  INVXLM U46 ( .A(test_se), .Y(n44) );
  INVXLM U47 ( .A(n44), .Y(n45) );
endmodule


module UART_TX_FSM_DATA_WIDTH8_test_1 ( DATA_VALID, CLK, RST, Ser_Done, PAR_EN, 
        busy, Ser_EN, mux_sel, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input DATA_VALID, CLK, RST, Ser_Done, PAR_EN, test_si, test_se;
  output busy, Ser_EN, test_so;
  wire   n6, n7, n8, n9, n10, n4, n5;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign test_so = n5;

  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(n4), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(current_state[0]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  INVX2M U6 ( .A(mux_sel[1]), .Y(Ser_EN) );
  OAI2B2X1M U7 ( .A1N(n6), .A0(n7), .B0(mux_sel[0]), .B1(n4), .Y(next_state[2]) );
  NAND2X2M U8 ( .A(n10), .B(n5), .Y(mux_sel[1]) );
  XNOR2X2M U9 ( .A(n4), .B(current_state[0]), .Y(n10) );
  NOR3X2M U10 ( .A(n8), .B(current_state[2]), .C(current_state[0]), .Y(
        next_state[0]) );
  AOI32X1M U11 ( .A0(Ser_Done), .A1(current_state[1]), .A2(PAR_EN), .B0(
        DATA_VALID), .B1(n4), .Y(n8) );
  INVX2M U12 ( .A(current_state[1]), .Y(n4) );
  OAI32X1M U13 ( .A0(n7), .A1(current_state[0]), .A2(n6), .B0(current_state[1]), .B1(mux_sel[0]), .Y(next_state[1]) );
  NAND2X2M U14 ( .A(current_state[0]), .B(n5), .Y(mux_sel[0]) );
  NAND3X2M U15 ( .A(mux_sel[0]), .B(n7), .C(n9), .Y(busy) );
  NAND3BX2M U16 ( .AN(current_state[0]), .B(n4), .C(current_state[2]), .Y(n9)
         );
  NAND2X2M U17 ( .A(current_state[1]), .B(n5), .Y(n7) );
  NOR2BX2M U18 ( .AN(Ser_Done), .B(PAR_EN), .Y(n6) );
  INVX2M U19 ( .A(current_state[2]), .Y(n5) );
endmodule


module UART_TX_ParityCalc_DATA_WIDTH8_test_1 ( P_DATA, DATA_VALID, busy, 
        PAR_TYPE, CLK, RST, par_bit, test_si, test_se );
  input [7:0] P_DATA;
  input DATA_VALID, busy, PAR_TYPE, CLK, RST, test_si, test_se;
  output par_bit;
  wire   N7, n1, n2, n3, n4, n5, n8, n10, n12, n14, n16, n18, n20, n22;
  wire   [7:0] data_reg;

  SDFFRQX2M par_bit_reg ( .D(N7), .SI(data_reg[7]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(par_bit) );
  SDFFRQX2M \data_reg_reg[5]  ( .D(n18), .SI(data_reg[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[5]) );
  SDFFRQX2M \data_reg_reg[1]  ( .D(n10), .SI(data_reg[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[1]) );
  SDFFRQX2M \data_reg_reg[4]  ( .D(n16), .SI(data_reg[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[4]) );
  SDFFRQX2M \data_reg_reg[0]  ( .D(n8), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data_reg[0]) );
  SDFFRQX2M \data_reg_reg[6]  ( .D(n20), .SI(data_reg[5]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[6]) );
  SDFFRQX2M \data_reg_reg[2]  ( .D(n12), .SI(data_reg[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[2]) );
  SDFFRQX2M \data_reg_reg[7]  ( .D(n22), .SI(data_reg[6]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[7]) );
  SDFFRQX2M \data_reg_reg[3]  ( .D(n14), .SI(data_reg[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(data_reg[3]) );
  NOR2BX2M U3 ( .AN(DATA_VALID), .B(busy), .Y(n1) );
  AO2B2X2M U4 ( .B0(P_DATA[0]), .B1(n1), .A0(data_reg[0]), .A1N(n1), .Y(n8) );
  AO2B2X2M U5 ( .B0(P_DATA[1]), .B1(n1), .A0(data_reg[1]), .A1N(n1), .Y(n10)
         );
  AO2B2X2M U6 ( .B0(P_DATA[2]), .B1(n1), .A0(data_reg[2]), .A1N(n1), .Y(n12)
         );
  AO2B2X2M U7 ( .B0(P_DATA[3]), .B1(n1), .A0(data_reg[3]), .A1N(n1), .Y(n14)
         );
  AO2B2X2M U8 ( .B0(P_DATA[4]), .B1(n1), .A0(data_reg[4]), .A1N(n1), .Y(n16)
         );
  AO2B2X2M U9 ( .B0(P_DATA[5]), .B1(n1), .A0(data_reg[5]), .A1N(n1), .Y(n18)
         );
  AO2B2X2M U10 ( .B0(P_DATA[6]), .B1(n1), .A0(data_reg[6]), .A1N(n1), .Y(n20)
         );
  AO2B2X2M U11 ( .B0(P_DATA[7]), .B1(n1), .A0(data_reg[7]), .A1N(n1), .Y(n22)
         );
  XOR3XLM U12 ( .A(n2), .B(n3), .C(PAR_TYPE), .Y(N7) );
  XOR3XLM U13 ( .A(data_reg[5]), .B(data_reg[4]), .C(n5), .Y(n2) );
  XOR3XLM U14 ( .A(data_reg[1]), .B(data_reg[0]), .C(n4), .Y(n3) );
  CLKXOR2X2M U15 ( .A(data_reg[7]), .B(data_reg[6]), .Y(n5) );
  CLKXOR2X2M U16 ( .A(data_reg[3]), .B(data_reg[2]), .Y(n4) );
endmodule


module UART_TX_MUX ( mux_sel, par_bit, Ser_Data, TX_OUT );
  input [1:0] mux_sel;
  input par_bit, Ser_Data;
  output TX_OUT;
  wire   n1;

  OAI2BB1X2M U3 ( .A0N(mux_sel[0]), .A1N(Ser_Data), .B0(n1), .Y(TX_OUT) );
  OAI21X2M U4 ( .A0(mux_sel[0]), .A1(par_bit), .B0(mux_sel[1]), .Y(n1) );
endmodule


module UART_TX_TOP_DATA_WIDTH8_test_1 ( P_DATA, CLK, RST, DATA_VALID, PAR_EN, 
        PAR_TYPE, TX_OUT, busy, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input CLK, RST, DATA_VALID, PAR_EN, PAR_TYPE, test_si, test_se;
  output TX_OUT, busy, test_so;
  wire   Ser_EN, Ser_Data, Ser_Done, par_bit, n1, n2, n4;
  wire   [1:0] mux_sel;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  UART_TX_serializer_DATA_WIDTH8_test_1 serializer ( .P_DATA(P_DATA), .CLK(CLK), .RST(n1), .Ser_EN(Ser_EN), .DATA_VALID(DATA_VALID), .busy(busy), .Ser_Data(
        Ser_Data), .Ser_Done(Ser_Done), .test_si(par_bit), .test_so(test_so), 
        .test_se(test_se) );
  UART_TX_FSM_DATA_WIDTH8_test_1 fsm ( .DATA_VALID(DATA_VALID), .CLK(CLK), 
        .RST(n1), .Ser_Done(Ser_Done), .PAR_EN(PAR_EN), .busy(busy), .Ser_EN(
        Ser_EN), .mux_sel(mux_sel), .test_si(test_si), .test_so(n4), .test_se(
        test_se) );
  UART_TX_ParityCalc_DATA_WIDTH8_test_1 parity_calc ( .P_DATA(P_DATA), 
        .DATA_VALID(DATA_VALID), .busy(busy), .PAR_TYPE(PAR_TYPE), .CLK(CLK), 
        .RST(n1), .par_bit(par_bit), .test_si(n4), .test_se(test_se) );
  UART_TX_MUX mux ( .mux_sel(mux_sel), .par_bit(par_bit), .Ser_Data(Ser_Data), 
        .TX_OUT(TX_OUT) );
endmodule


module Edge_Bit_Counter_test_1 ( edge_cnt_en, CLK, RST, prescale, bit_done, 
        bit_cnt, edge_cnt, test_si, test_se );
  input [5:0] prescale;
  output [3:0] bit_cnt;
  output [4:0] edge_cnt;
  input edge_cnt_en, CLK, RST, test_si, test_se;
  output bit_done;
  wire   N7, N8, N9, N10, N11, N12, N13, N14, N20, N21, N22, N23, N24, N30,
         N31, N32, N33, N34, N35, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, \add_29/carry[4] , \add_29/carry[3] , \add_29/carry[2] , n1, n2,
         n3, n4, n15, n16, n17, n18, n19, n30, n31, n32, n33, n34, n35, n36,
         n37, n40, n41;

  SDFFRQX2M \bit_cnt_reg[3]  ( .D(n29), .SI(bit_cnt[2]), .SE(n41), .CK(CLK), 
        .RN(RST), .Q(bit_cnt[3]) );
  SDFFRQX2M bit_done_reg ( .D(N30), .SI(bit_cnt[3]), .SE(n41), .CK(CLK), .RN(
        RST), .Q(bit_done) );
  SDFFRQX2M \bit_cnt_reg[1]  ( .D(n27), .SI(n36), .SE(n41), .CK(CLK), .RN(RST), 
        .Q(bit_cnt[1]) );
  SDFFRQX2M \bit_cnt_reg[0]  ( .D(n28), .SI(test_si), .SE(n41), .CK(CLK), .RN(
        RST), .Q(bit_cnt[0]) );
  SDFFRQX2M \bit_cnt_reg[2]  ( .D(n26), .SI(n37), .SE(n41), .CK(CLK), .RN(RST), 
        .Q(bit_cnt[2]) );
  SDFFRQX2M \edge_cnt_reg[4]  ( .D(N35), .SI(edge_cnt[3]), .SE(n41), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[4]) );
  SDFFRQX2M \edge_cnt_reg[0]  ( .D(N31), .SI(bit_done), .SE(n41), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[0]) );
  SDFFRQX2M \edge_cnt_reg[3]  ( .D(N34), .SI(edge_cnt[2]), .SE(n41), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[3]) );
  SDFFRQX2M \edge_cnt_reg[2]  ( .D(N33), .SI(edge_cnt[1]), .SE(n41), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[2]) );
  SDFFRQX2M \edge_cnt_reg[1]  ( .D(N32), .SI(N20), .SE(n41), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  INVX2M U8 ( .A(n23), .Y(n33) );
  NOR2X2M U9 ( .A(n35), .B(n34), .Y(N30) );
  NOR2X2M U15 ( .A(n34), .B(N14), .Y(n23) );
  NOR3X2M U16 ( .A(n37), .B(n36), .C(n35), .Y(n21) );
  INVX2M U17 ( .A(N14), .Y(n35) );
  AND2X2M U18 ( .A(N21), .B(n23), .Y(N32) );
  AND2X2M U19 ( .A(N22), .B(n23), .Y(N33) );
  AND2X2M U20 ( .A(N23), .B(n23), .Y(N34) );
  INVX2M U21 ( .A(edge_cnt_en), .Y(n34) );
  OAI32X1M U22 ( .A0(n34), .A1(bit_cnt[0]), .A2(n23), .B0(n36), .B1(n33), .Y(
        n28) );
  OAI22X1M U23 ( .A0(n37), .A1(n33), .B0(n22), .B1(n34), .Y(n27) );
  AOI32X1M U24 ( .A0(n33), .A1(n37), .A2(bit_cnt[0]), .B0(bit_cnt[1]), .B1(n36), .Y(n22) );
  OR2X2M U25 ( .A(prescale[1]), .B(prescale[0]), .Y(n1) );
  NOR2X2M U26 ( .A(n24), .B(n34), .Y(n29) );
  CLKXOR2X2M U27 ( .A(n25), .B(bit_cnt[3]), .Y(n24) );
  NAND2X2M U28 ( .A(n21), .B(bit_cnt[2]), .Y(n25) );
  NOR2X2M U29 ( .A(n20), .B(n34), .Y(n26) );
  XNOR2X2M U30 ( .A(n21), .B(bit_cnt[2]), .Y(n20) );
  AND2X2M U31 ( .A(N24), .B(n23), .Y(N35) );
  AND2X2M U32 ( .A(N20), .B(n23), .Y(N31) );
  INVX2M U33 ( .A(bit_cnt[1]), .Y(n37) );
  INVX2M U34 ( .A(bit_cnt[0]), .Y(n36) );
  ADDHX1M U35 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_29/carry[2] ), .S(
        N21) );
  ADDHX1M U36 ( .A(edge_cnt[2]), .B(\add_29/carry[2] ), .CO(\add_29/carry[3] ), 
        .S(N22) );
  ADDHX1M U37 ( .A(edge_cnt[3]), .B(\add_29/carry[3] ), .CO(\add_29/carry[4] ), 
        .S(N23) );
  CLKINVX1M U38 ( .A(prescale[0]), .Y(N7) );
  OAI2BB1X1M U39 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n1), .Y(N8) );
  OR2X1M U40 ( .A(n1), .B(prescale[2]), .Y(n2) );
  OAI2BB1X1M U41 ( .A0N(n1), .A1N(prescale[2]), .B0(n2), .Y(N9) );
  OR2X1M U42 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U43 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N10) );
  OR2X1M U44 ( .A(n3), .B(prescale[4]), .Y(n4) );
  OAI2BB1X1M U45 ( .A0N(n3), .A1N(prescale[4]), .B0(n4), .Y(N11) );
  NOR2X1M U46 ( .A(n4), .B(prescale[5]), .Y(N13) );
  AO21XLM U47 ( .A0(n4), .A1(prescale[5]), .B0(N13), .Y(N12) );
  CLKINVX1M U48 ( .A(edge_cnt[0]), .Y(N20) );
  CLKXOR2X2M U49 ( .A(\add_29/carry[4] ), .B(edge_cnt[4]), .Y(N24) );
  NOR2BX1M U50 ( .AN(edge_cnt[0]), .B(N7), .Y(n15) );
  OAI2B2X1M U51 ( .A1N(N8), .A0(n15), .B0(edge_cnt[1]), .B1(n15), .Y(n18) );
  NOR2BX1M U52 ( .AN(N7), .B(edge_cnt[0]), .Y(n16) );
  OAI2B2X1M U53 ( .A1N(edge_cnt[1]), .A0(n16), .B0(N8), .B1(n16), .Y(n17) );
  NAND4BBX1M U54 ( .AN(N13), .BN(N12), .C(n18), .D(n17), .Y(n32) );
  CLKXOR2X2M U55 ( .A(N11), .B(edge_cnt[4]), .Y(n31) );
  CLKXOR2X2M U56 ( .A(N9), .B(edge_cnt[2]), .Y(n30) );
  CLKXOR2X2M U57 ( .A(N10), .B(edge_cnt[3]), .Y(n19) );
  NOR4X1M U58 ( .A(n32), .B(n31), .C(n30), .D(n19), .Y(N14) );
  INVXLM U59 ( .A(test_se), .Y(n40) );
  INVXLM U60 ( .A(n40), .Y(n41) );
endmodule


module Parity_Check_test_1 ( par_chk_en, sampled_bit, CLK, RST, PAR_TYPE, 
        frame_end, P_DATA, par_error, test_se );
  input [7:0] P_DATA;
  input par_chk_en, sampled_bit, CLK, RST, PAR_TYPE, frame_end, test_se;
  output par_error;
  wire   n3, n4, n5, n6, n7, n8, n9, n10, n2;

  SDFFRQX2M par_error_reg ( .D(n10), .SI(frame_end), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(par_error) );
  XOR3XLM U4 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n9), .Y(n6) );
  XNOR2X2M U5 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n9) );
  NOR2X2M U6 ( .A(frame_end), .B(n3), .Y(n10) );
  AOI22X1M U7 ( .A0(par_chk_en), .A1(n4), .B0(par_error), .B1(n2), .Y(n3) );
  INVX2M U8 ( .A(par_chk_en), .Y(n2) );
  XOR3XLM U9 ( .A(n5), .B(n6), .C(n7), .Y(n4) );
  XOR3XLM U10 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n8), .Y(n7) );
  XNOR2X2M U11 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n8) );
  CLKXOR2X2M U12 ( .A(sampled_bit), .B(PAR_TYPE), .Y(n5) );
endmodule


module Start_Check_test_1 ( strt_chk_en, sampled_bit, CLK, RST, frame_end, 
        strt_glitch, test_se );
  input strt_chk_en, sampled_bit, CLK, RST, frame_end, test_se;
  output strt_glitch;
  wire   n3, n4, n2;

  SDFFRQX2M strt_glitch_reg ( .D(n4), .SI(sampled_bit), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(strt_glitch) );
  NOR2X2M U4 ( .A(frame_end), .B(n3), .Y(n4) );
  AOI22X1M U5 ( .A0(strt_chk_en), .A1(sampled_bit), .B0(strt_glitch), .B1(n2), 
        .Y(n3) );
  INVX2M U6 ( .A(strt_chk_en), .Y(n2) );
endmodule


module Stop_Check_test_1 ( stp_chk_en, sampled_bit, CLK, RST, frame_end, 
        stp_error, test_si, test_se );
  input stp_chk_en, sampled_bit, CLK, RST, frame_end, test_si, test_se;
  output stp_error;
  wire   n3, n4, n2, n7, n8;

  SDFFRQX2M stp_error_reg ( .D(n4), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(stp_error) );
  NOR2X2M U4 ( .A(frame_end), .B(n3), .Y(n4) );
  AOI2BB2XLM U5 ( .B0(n2), .B1(n8), .A0N(sampled_bit), .A1N(n2), .Y(n3) );
  INVX2M U6 ( .A(stp_chk_en), .Y(n2) );
  INVXLM U7 ( .A(stp_error), .Y(n7) );
  INVXLM U8 ( .A(n7), .Y(n8) );
endmodule


module Data_Sampling_test_1 ( prescale, data_sample_en, edge_cnt, RX_IN, CLK, 
        RST, sampled_bit, test_si, test_se );
  input [5:0] prescale;
  input [4:0] edge_cnt;
  input data_sample_en, RX_IN, CLK, RST, test_si, test_se;
  output sampled_bit;
  wire   sample_reg1, sample_reg2, sample_reg3, n11, n13, n18, n19, n21, n23,
         n25, n29, n30, n31, \add_15/carry[4] , \add_15/carry[3] ,
         \add_15/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n12, n14,
         n15, n16, n17, n20, n22, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48;
  wire   [5:0] sample1;
  wire   [5:0] sample3;

  SDFFRQX2M sample_reg3_reg ( .D(n29), .SI(sample_reg2), .SE(test_se), .CK(CLK), .RN(RST), .Q(sample_reg3) );
  SDFFRQX2M sample_reg1_reg ( .D(n31), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(sample_reg1) );
  SDFFRQX2M sample_reg2_reg ( .D(n30), .SI(sample_reg1), .SE(test_se), .CK(CLK), .RN(RST), .Q(sample_reg2) );
  SDFFRQX2M sampled_bit_reg ( .D(n25), .SI(sample_reg3), .SE(test_se), .CK(CLK), .RN(RST), .Q(sampled_bit) );
  OR4X1M U3 ( .A(n44), .B(n43), .C(n42), .D(n41), .Y(n1) );
  OR4X1M U4 ( .A(n36), .B(n35), .C(n34), .D(n33), .Y(n2) );
  OR4X1M U5 ( .A(n16), .B(n15), .C(n14), .D(n12), .Y(n3) );
  INVX2M U6 ( .A(data_sample_en), .Y(n45) );
  OAI22X1M U7 ( .A0(n1), .A1(n18), .B0(n19), .B1(n48), .Y(n29) );
  NOR2X2M U8 ( .A(n45), .B(n1), .Y(n19) );
  OAI22X1M U9 ( .A0(n18), .A1(n2), .B0(n21), .B1(n47), .Y(n30) );
  NOR2X2M U10 ( .A(n45), .B(n2), .Y(n21) );
  OAI22X1M U11 ( .A0(n18), .A1(n3), .B0(n23), .B1(n46), .Y(n31) );
  NOR2X2M U12 ( .A(n45), .B(n3), .Y(n23) );
  NAND2X2M U13 ( .A(RX_IN), .B(data_sample_en), .Y(n18) );
  ADDHX1M U14 ( .A(prescale[5]), .B(\add_15/carry[4] ), .CO(sample3[5]), .S(
        sample3[4]) );
  OAI2BB2X1M U15 ( .B0(n11), .B1(n45), .A0N(sampled_bit), .A1N(n45), .Y(n25)
         );
  AOI21X2M U16 ( .A0(sample_reg2), .A1(sample_reg1), .B0(n13), .Y(n11) );
  AOI21X2M U17 ( .A0(n47), .A1(n46), .B0(n48), .Y(n13) );
  OR2X2M U18 ( .A(prescale[2]), .B(prescale[1]), .Y(n4) );
  ADDHX1M U19 ( .A(prescale[4]), .B(\add_15/carry[3] ), .CO(\add_15/carry[4] ), 
        .S(sample3[3]) );
  ADDHX1M U20 ( .A(prescale[3]), .B(\add_15/carry[2] ), .CO(\add_15/carry[3] ), 
        .S(sample3[2]) );
  ADDHX1M U21 ( .A(prescale[2]), .B(prescale[1]), .CO(\add_15/carry[2] ), .S(
        sample3[1]) );
  INVX2M U22 ( .A(sample_reg2), .Y(n47) );
  INVX2M U23 ( .A(sample_reg1), .Y(n46) );
  INVX2M U24 ( .A(sample_reg3), .Y(n48) );
  CLKINVX1M U29 ( .A(prescale[1]), .Y(sample1[0]) );
  OAI2BB1X1M U30 ( .A0N(prescale[1]), .A1N(prescale[2]), .B0(n4), .Y(
        sample1[1]) );
  OR2X1M U31 ( .A(n4), .B(prescale[3]), .Y(n5) );
  OAI2BB1X1M U32 ( .A0N(n4), .A1N(prescale[3]), .B0(n5), .Y(sample1[2]) );
  XNOR2X1M U33 ( .A(prescale[4]), .B(n5), .Y(sample1[3]) );
  NOR3X1M U34 ( .A(prescale[4]), .B(prescale[5]), .C(n5), .Y(sample1[5]) );
  OAI21X1M U35 ( .A0(prescale[4]), .A1(n5), .B0(prescale[5]), .Y(n6) );
  NAND2BX1M U36 ( .AN(sample1[5]), .B(n6), .Y(sample1[4]) );
  NOR2BX1M U37 ( .AN(sample1[0]), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U38 ( .A1N(edge_cnt[1]), .A0(n7), .B0(sample1[1]), .B1(n7), .Y(n10) );
  NOR2BX1M U39 ( .AN(edge_cnt[0]), .B(sample1[0]), .Y(n8) );
  OAI2B2X1M U40 ( .A1N(sample1[1]), .A0(n8), .B0(edge_cnt[1]), .B1(n8), .Y(n9)
         );
  NAND3BX1M U41 ( .AN(sample1[5]), .B(n10), .C(n9), .Y(n16) );
  CLKXOR2X2M U42 ( .A(sample1[4]), .B(edge_cnt[4]), .Y(n15) );
  CLKXOR2X2M U43 ( .A(sample1[2]), .B(edge_cnt[2]), .Y(n14) );
  CLKXOR2X2M U44 ( .A(sample1[3]), .B(edge_cnt[3]), .Y(n12) );
  CLKXOR2X2M U45 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n36) );
  NOR2BX1M U46 ( .AN(prescale[1]), .B(edge_cnt[0]), .Y(n17) );
  OAI2B2X1M U47 ( .A1N(edge_cnt[1]), .A0(n17), .B0(prescale[2]), .B1(n17), .Y(
        n32) );
  NOR2BX1M U48 ( .AN(edge_cnt[0]), .B(prescale[1]), .Y(n20) );
  OAI2B2X1M U49 ( .A1N(prescale[2]), .A0(n20), .B0(edge_cnt[1]), .B1(n20), .Y(
        n22) );
  CLKNAND2X2M U50 ( .A(n32), .B(n22), .Y(n35) );
  CLKXOR2X2M U51 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n34) );
  CLKXOR2X2M U52 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n33) );
  NOR2BX1M U53 ( .AN(sample1[0]), .B(edge_cnt[0]), .Y(n37) );
  OAI2B2X1M U54 ( .A1N(edge_cnt[1]), .A0(n37), .B0(sample3[1]), .B1(n37), .Y(
        n40) );
  NOR2BX1M U55 ( .AN(edge_cnt[0]), .B(sample1[0]), .Y(n38) );
  OAI2B2X1M U56 ( .A1N(sample3[1]), .A0(n38), .B0(edge_cnt[1]), .B1(n38), .Y(
        n39) );
  NAND3BX1M U57 ( .AN(sample3[5]), .B(n40), .C(n39), .Y(n44) );
  CLKXOR2X2M U58 ( .A(sample3[4]), .B(edge_cnt[4]), .Y(n43) );
  CLKXOR2X2M U59 ( .A(sample3[2]), .B(edge_cnt[2]), .Y(n42) );
  CLKXOR2X2M U60 ( .A(sample3[3]), .B(edge_cnt[3]), .Y(n41) );
endmodule


module Deserializer_DATA_WIDTH8_test_1 ( deser_en, sampled_bit, CLK, RST, 
        P_DATA, test_si, test_so, test_se );
  output [7:0] P_DATA;
  input deser_en, sampled_bit, CLK, RST, test_si, test_se;
  output test_so;
  wire   n10, n12, n14, n16, n18, n20, n22, n24, n1, n2, n3, n4, n5, n6, n7,
         n8, n25;
  assign test_so = n3;

  SDFFRQX2M \P_DATA_reg[0]  ( .D(n10), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[0]) );
  SDFFRQX2M \P_DATA_reg[1]  ( .D(n12), .SI(P_DATA[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[1]) );
  SDFFRQX2M \P_DATA_reg[4]  ( .D(n18), .SI(n7), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[4]) );
  SDFFRQX2M \P_DATA_reg[7]  ( .D(n24), .SI(n4), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[7]) );
  SDFFRQX2M \P_DATA_reg[3]  ( .D(n16), .SI(n8), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[3]) );
  SDFFRQX2M \P_DATA_reg[2]  ( .D(n14), .SI(n25), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[2]) );
  SDFFRQX2M \P_DATA_reg[5]  ( .D(n20), .SI(n6), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[5]) );
  SDFFRQX2M \P_DATA_reg[6]  ( .D(n22), .SI(n5), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[6]) );
  OAI22X1M U2 ( .A0(n2), .A1(n8), .B0(n1), .B1(n25), .Y(n12) );
  OAI22X1M U3 ( .A0(n2), .A1(n7), .B0(n1), .B1(n8), .Y(n14) );
  OAI22X1M U4 ( .A0(n2), .A1(n6), .B0(n1), .B1(n7), .Y(n16) );
  OAI22X1M U5 ( .A0(n2), .A1(n5), .B0(n1), .B1(n6), .Y(n18) );
  OAI22X1M U6 ( .A0(n2), .A1(n4), .B0(n1), .B1(n5), .Y(n20) );
  OAI22X1M U7 ( .A0(n2), .A1(n3), .B0(n1), .B1(n4), .Y(n22) );
  INVX2M U8 ( .A(n1), .Y(n2) );
  OAI2BB2X1M U9 ( .B0(n1), .B1(n3), .A0N(sampled_bit), .A1N(n1), .Y(n24) );
  OAI2BB2X1M U10 ( .B0(n25), .B1(n2), .A0N(P_DATA[0]), .A1N(n2), .Y(n10) );
  BUFX2M U11 ( .A(deser_en), .Y(n1) );
  INVX2M U12 ( .A(P_DATA[2]), .Y(n8) );
  INVX2M U13 ( .A(P_DATA[6]), .Y(n4) );
  INVX2M U14 ( .A(P_DATA[7]), .Y(n3) );
  INVX2M U15 ( .A(P_DATA[3]), .Y(n7) );
  INVX2M U16 ( .A(P_DATA[1]), .Y(n25) );
  INVX2M U17 ( .A(P_DATA[4]), .Y(n6) );
  INVX2M U26 ( .A(P_DATA[5]), .Y(n5) );
endmodule


module UART_RX_FSM_test_1 ( RX_IN, PAR_EN, par_error, strt_glitch, stp_error, 
        edge_cnt, bit_cnt, bit_done, CLK, RST, edge_cnt_en, data_sample_en, 
        par_chk_en, strt_chk_en, stp_chk_en, deser_en, DATA_VALID, frame_end, 
        test_se );
  input [4:0] edge_cnt;
  input [3:0] bit_cnt;
  input RX_IN, PAR_EN, par_error, strt_glitch, stp_error, bit_done, CLK, RST,
         test_se;
  output edge_cnt_en, data_sample_en, par_chk_en, strt_chk_en, stp_chk_en,
         deser_en, DATA_VALID, frame_end;
  wire   N71, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n6, n7,
         n8, n9, n10, n22, n25, n26;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  SDFFRQX2M frame_end_reg ( .D(N71), .SI(current_state[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(frame_end) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(edge_cnt[4]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(n6), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(current_state[1]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[2]) );
  INVX2M U7 ( .A(n16), .Y(n7) );
  NOR3X2M U8 ( .A(n6), .B(n9), .C(n7), .Y(par_chk_en) );
  NOR2X2M U9 ( .A(n13), .B(n9), .Y(stp_chk_en) );
  AOI2B1X1M U10 ( .A1N(next_state[0]), .A0(next_state[2]), .B0(n13), .Y(N71)
         );
  INVX2M U11 ( .A(n17), .Y(n10) );
  NOR2X2M U12 ( .A(n8), .B(current_state[2]), .Y(n16) );
  NAND3X2M U13 ( .A(n6), .B(n8), .C(current_state[2]), .Y(n13) );
  INVX2M U14 ( .A(current_state[0]), .Y(n6) );
  INVX2M U15 ( .A(current_state[1]), .Y(n8) );
  NOR4X1M U16 ( .A(n6), .B(n9), .C(current_state[1]), .D(current_state[2]), 
        .Y(strt_chk_en) );
  OAI2B2X1M U17 ( .A1N(stp_chk_en), .A0(n26), .B0(current_state[2]), .B1(n18), 
        .Y(next_state[0]) );
  AOI22X1M U18 ( .A0(n19), .A1(n6), .B0(current_state[0]), .B1(n9), .Y(n18) );
  OAI32X1M U19 ( .A0(n22), .A1(n8), .A2(n17), .B0(current_state[1]), .B1(RX_IN), .Y(n19) );
  OAI2B2X1M U20 ( .A1N(strt_chk_en), .A0(strt_glitch), .B0(n11), .B1(n7), .Y(
        next_state[1]) );
  NOR2X2M U21 ( .A(n12), .B(n9), .Y(n11) );
  AOI21X2M U22 ( .A0(n10), .A1(n22), .B0(current_state[0]), .Y(n12) );
  INVX2M U23 ( .A(bit_done), .Y(n9) );
  NAND4X2M U24 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .C(n20), .D(bit_done), .Y(n17) );
  NOR2X2M U25 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .Y(n20) );
  NOR4X1M U26 ( .A(n21), .B(current_state[1]), .C(n26), .D(par_error), .Y(
        DATA_VALID) );
  NAND2X2M U27 ( .A(current_state[2]), .B(current_state[0]), .Y(n21) );
  NAND2X2M U28 ( .A(n14), .B(n15), .Y(next_state[2]) );
  AO21XLM U29 ( .A0(bit_done), .A1(n26), .B0(n13), .Y(n15) );
  AOI31X2M U30 ( .A0(n16), .A1(n22), .A2(n10), .B0(par_chk_en), .Y(n14) );
  NOR3X2M U31 ( .A(n7), .B(current_state[0]), .C(n9), .Y(deser_en) );
  INVX2M U32 ( .A(PAR_EN), .Y(n22) );
  BUFX2M U33 ( .A(edge_cnt_en), .Y(data_sample_en) );
  OAI211X2M U34 ( .A0(current_state[2]), .A1(n6), .B0(n7), .C0(n13), .Y(
        edge_cnt_en) );
  INVXLM U35 ( .A(stp_error), .Y(n25) );
  INVXLM U36 ( .A(n25), .Y(n26) );
endmodule


module UART_RX_TOP_DATA_WIDTH8_test_1 ( RX_IN, prescale, PAR_EN, PAR_TYPE, CLK, 
        RST, DATA_VALID, P_DATA, parity_error, framing_error, test_si2, 
        test_si1, test_so1, test_se );
  input [5:0] prescale;
  output [7:0] P_DATA;
  input RX_IN, PAR_EN, PAR_TYPE, CLK, RST, test_si2, test_si1, test_se;
  output DATA_VALID, parity_error, framing_error, test_so1;
  wire   edge_cnt_en, bit_done, frame_end, sampled_bit, par_chk_en,
         strt_chk_en, strt_glitch, stp_chk_en, data_sample_en, deser_en, n1,
         n2, n3;
  wire   [4:0] edge_cnt;
  wire   [3:0] bit_cnt;
  assign test_so1 = strt_glitch;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  Edge_Bit_Counter_test_1 edge_bit_cnt ( .edge_cnt_en(edge_cnt_en), .CLK(CLK), 
        .RST(n1), .prescale(prescale), .bit_done(bit_done), .bit_cnt(bit_cnt), 
        .edge_cnt(edge_cnt), .test_si(n3), .test_se(test_se) );
  Parity_Check_test_1 par_chk ( .par_chk_en(par_chk_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .PAR_TYPE(PAR_TYPE), .frame_end(
        frame_end), .P_DATA(P_DATA), .par_error(parity_error), .test_se(
        test_se) );
  Start_Check_test_1 strt_chk ( .strt_chk_en(strt_chk_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .frame_end(frame_end), 
        .strt_glitch(strt_glitch), .test_se(test_se) );
  Stop_Check_test_1 stp_chk ( .stp_chk_en(stp_chk_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .frame_end(frame_end), .stp_error(
        framing_error), .test_si(test_si2), .test_se(test_se) );
  Data_Sampling_test_1 sample ( .prescale(prescale), .data_sample_en(
        data_sample_en), .edge_cnt(edge_cnt), .RX_IN(RX_IN), .CLK(CLK), .RST(
        n1), .sampled_bit(sampled_bit), .test_si(parity_error), .test_se(
        test_se) );
  Deserializer_DATA_WIDTH8_test_1 deser ( .deser_en(deser_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .P_DATA(P_DATA), .test_si(test_si1), 
        .test_so(n3), .test_se(test_se) );
  UART_RX_FSM_test_1 fsm ( .RX_IN(RX_IN), .PAR_EN(PAR_EN), .par_error(
        parity_error), .strt_glitch(strt_glitch), .stp_error(framing_error), 
        .edge_cnt(edge_cnt), .bit_cnt(bit_cnt), .bit_done(bit_done), .CLK(CLK), 
        .RST(n1), .edge_cnt_en(edge_cnt_en), .data_sample_en(data_sample_en), 
        .par_chk_en(par_chk_en), .strt_chk_en(strt_chk_en), .stp_chk_en(
        stp_chk_en), .deser_en(deser_en), .DATA_VALID(DATA_VALID), .frame_end(
        frame_end), .test_se(test_se) );
endmodule


module UART_TOP_DATA_WIDTH8_test_1 ( TX_CLK, TX_IN_V, TX_IN_P, RST, RX_CLK, 
        prescale, RX_IN_S, PAR_EN, PAR_TYPE, TX_OUT_S, TX_OUT_V, RX_OUT_P, 
        RX_OUT_V, parity_error, framing_error, test_si, test_se );
  input [7:0] TX_IN_P;
  input [5:0] prescale;
  output [7:0] RX_OUT_P;
  input TX_CLK, TX_IN_V, RST, RX_CLK, RX_IN_S, PAR_EN, PAR_TYPE, test_si,
         test_se;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, parity_error, framing_error;
  wire   n1, n2, n3, n4;

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  UART_TX_TOP_DATA_WIDTH8_test_1 uart_tx ( .P_DATA(TX_IN_P), .CLK(TX_CLK), 
        .RST(n1), .DATA_VALID(TX_IN_V), .PAR_EN(PAR_EN), .PAR_TYPE(PAR_TYPE), 
        .TX_OUT(TX_OUT_S), .busy(TX_OUT_V), .test_si(n4), .test_so(n3), 
        .test_se(test_se) );
  UART_RX_TOP_DATA_WIDTH8_test_1 uart_rx ( .RX_IN(RX_IN_S), .prescale(prescale), .PAR_EN(PAR_EN), .PAR_TYPE(PAR_TYPE), .CLK(RX_CLK), .RST(n1), .DATA_VALID(
        RX_OUT_V), .P_DATA(RX_OUT_P), .parity_error(parity_error), 
        .framing_error(framing_error), .test_si2(n3), .test_si1(test_si), 
        .test_so1(n4), .test_se(test_se) );
endmodule


module Regfile_8x16_DATA_WIDTH8_ADDR_WIDTH4_test_1 ( WrEn, RdEn, CLK, RST, 
        WrData, Address, RdData_Valid, RdData, Reg0, Reg1, Reg2, Reg3, 
        test_si3, test_si2, test_si1, test_so3, test_so2, test_so1, test_se );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] Reg0;
  output [7:0] Reg1;
  output [7:0] Reg2;
  output [7:0] Reg3;
  input WrEn, RdEn, CLK, RST, test_si3, test_si2, test_si1, test_se;
  output RdData_Valid, test_so3, test_so2, test_so1;
  wire   N10, N11, N12, N13, \Reg_File[15][7] , \Reg_File[15][6] ,
         \Reg_File[15][5] , \Reg_File[15][4] , \Reg_File[15][3] ,
         \Reg_File[15][2] , \Reg_File[15][1] , \Reg_File[15][0] ,
         \Reg_File[14][7] , \Reg_File[14][6] , \Reg_File[14][5] ,
         \Reg_File[14][4] , \Reg_File[14][3] , \Reg_File[14][2] ,
         \Reg_File[14][1] , \Reg_File[14][0] , \Reg_File[13][7] ,
         \Reg_File[13][6] , \Reg_File[13][5] , \Reg_File[13][4] ,
         \Reg_File[13][3] , \Reg_File[13][2] , \Reg_File[13][1] ,
         \Reg_File[13][0] , \Reg_File[12][7] , \Reg_File[12][6] ,
         \Reg_File[12][5] , \Reg_File[12][4] , \Reg_File[12][3] ,
         \Reg_File[12][2] , \Reg_File[12][1] , \Reg_File[12][0] ,
         \Reg_File[11][7] , \Reg_File[11][6] , \Reg_File[11][5] ,
         \Reg_File[11][4] , \Reg_File[11][3] , \Reg_File[11][2] ,
         \Reg_File[11][1] , \Reg_File[11][0] , \Reg_File[10][7] ,
         \Reg_File[10][6] , \Reg_File[10][5] , \Reg_File[10][4] ,
         \Reg_File[10][3] , \Reg_File[10][2] , \Reg_File[10][1] ,
         \Reg_File[10][0] , \Reg_File[9][7] , \Reg_File[9][6] ,
         \Reg_File[9][5] , \Reg_File[9][4] , \Reg_File[9][3] ,
         \Reg_File[9][2] , \Reg_File[9][1] , \Reg_File[9][0] ,
         \Reg_File[8][7] , \Reg_File[8][6] , \Reg_File[8][5] ,
         \Reg_File[8][4] , \Reg_File[8][3] , \Reg_File[8][2] ,
         \Reg_File[8][1] , \Reg_File[8][0] , \Reg_File[7][7] ,
         \Reg_File[7][6] , \Reg_File[7][5] , \Reg_File[7][4] ,
         \Reg_File[7][3] , \Reg_File[7][2] , \Reg_File[7][1] ,
         \Reg_File[7][0] , \Reg_File[6][7] , \Reg_File[6][6] ,
         \Reg_File[6][5] , \Reg_File[6][4] , \Reg_File[6][3] ,
         \Reg_File[6][2] , \Reg_File[6][1] , \Reg_File[6][0] ,
         \Reg_File[5][7] , \Reg_File[5][6] , \Reg_File[5][5] ,
         \Reg_File[5][4] , \Reg_File[5][3] , \Reg_File[5][2] ,
         \Reg_File[5][1] , \Reg_File[5][0] , \Reg_File[4][7] ,
         \Reg_File[4][6] , \Reg_File[4][5] , \Reg_File[4][4] ,
         \Reg_File[4][3] , \Reg_File[4][2] , \Reg_File[4][1] ,
         \Reg_File[4][0] , N35, N36, N37, N38, N39, N40, N41, N42, N59, n148,
         n149, n150, n151, n152, n153, n154, n155, n156, n157, n158, n159,
         n160, n161, n162, n163, n164, n165, n166, n167, n168, n169, n170,
         n171, n172, n173, n174, n175, n176, n177, n178, n179, n180, n181,
         n182, n183, n184, n185, n186, n187, n188, n189, n190, n191, n192,
         n193, n194, n195, n196, n197, n198, n199, n200, n201, n202, n203,
         n204, n205, n206, n207, n208, n209, n210, n211, n212, n213, n214,
         n215, n216, n217, n218, n219, n220, n221, n222, n223, n224, n225,
         n226, n227, n228, n229, n230, n231, n232, n233, n234, n235, n236,
         n237, n238, n239, n240, n241, n242, n243, n244, n245, n246, n247,
         n248, n249, n250, n251, n252, n253, n254, n255, n256, n257, n258,
         n259, n260, n261, n262, n263, n264, n265, n266, n267, n268, n269,
         n270, n271, n272, n273, n274, n275, n276, n277, n278, n279, n280,
         n281, n282, n283, n284, n285, n286, n287, n288, n289, n290, n291,
         n292, n293, n294, n295, n296, n297, n298, n299, n300, n301, n302,
         n303, n304, n305, n306, n307, n308, n309, n310, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n311, n312, n313, n314, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n347, n348,
         n349, n350, n351, n352, n353, n354, n355, n356, n357, n358, n359,
         n360, n361, n362, n363, n368, n369, n370, n371;
  assign N10 = Address[0];
  assign N11 = Address[1];
  assign N12 = Address[2];
  assign N13 = Address[3];
  assign test_so3 = \Reg_File[15][7] ;
  assign test_so2 = \Reg_File[14][7] ;
  assign test_so1 = \Reg_File[4][1] ;

  SDFFRQX2M \RdData_reg[7]  ( .D(n182), .SI(RdData[6]), .SE(n371), .CK(CLK), 
        .RN(n341), .Q(RdData[7]) );
  SDFFRQX2M \RdData_reg[6]  ( .D(n181), .SI(RdData[5]), .SE(n370), .CK(CLK), 
        .RN(n341), .Q(RdData[6]) );
  SDFFRQX2M \RdData_reg[5]  ( .D(n180), .SI(RdData[4]), .SE(n369), .CK(CLK), 
        .RN(n341), .Q(RdData[5]) );
  SDFFRQX2M \RdData_reg[4]  ( .D(n179), .SI(RdData[3]), .SE(n368), .CK(CLK), 
        .RN(n341), .Q(RdData[4]) );
  SDFFRQX2M \RdData_reg[3]  ( .D(n178), .SI(RdData[2]), .SE(n371), .CK(CLK), 
        .RN(n341), .Q(RdData[3]) );
  SDFFRQX2M \RdData_reg[2]  ( .D(n177), .SI(RdData[1]), .SE(n370), .CK(CLK), 
        .RN(n341), .Q(RdData[2]) );
  SDFFRQX2M \RdData_reg[1]  ( .D(n176), .SI(RdData[0]), .SE(n369), .CK(CLK), 
        .RN(n341), .Q(RdData[1]) );
  SDFFRQX2M \RdData_reg[0]  ( .D(n175), .SI(RdData_Valid), .SE(n368), .CK(CLK), 
        .RN(n341), .Q(RdData[0]) );
  SDFFRQX2M \Reg_File_reg[13][7]  ( .D(n294), .SI(\Reg_File[13][6] ), .SE(n371), .CK(CLK), .RN(n349), .Q(\Reg_File[13][7] ) );
  SDFFRQX2M \Reg_File_reg[13][6]  ( .D(n293), .SI(\Reg_File[13][5] ), .SE(n370), .CK(CLK), .RN(n349), .Q(\Reg_File[13][6] ) );
  SDFFRQX2M \Reg_File_reg[13][5]  ( .D(n292), .SI(\Reg_File[13][4] ), .SE(n369), .CK(CLK), .RN(n349), .Q(\Reg_File[13][5] ) );
  SDFFRQX2M \Reg_File_reg[13][4]  ( .D(n291), .SI(\Reg_File[13][3] ), .SE(n368), .CK(CLK), .RN(n349), .Q(\Reg_File[13][4] ) );
  SDFFRQX2M \Reg_File_reg[13][3]  ( .D(n290), .SI(\Reg_File[13][2] ), .SE(n371), .CK(CLK), .RN(n349), .Q(\Reg_File[13][3] ) );
  SDFFRQX2M \Reg_File_reg[13][2]  ( .D(n289), .SI(\Reg_File[13][1] ), .SE(n370), .CK(CLK), .RN(n349), .Q(\Reg_File[13][2] ) );
  SDFFRQX2M \Reg_File_reg[13][1]  ( .D(n288), .SI(\Reg_File[13][0] ), .SE(n369), .CK(CLK), .RN(n349), .Q(\Reg_File[13][1] ) );
  SDFFRQX2M \Reg_File_reg[13][0]  ( .D(n287), .SI(\Reg_File[12][7] ), .SE(n368), .CK(CLK), .RN(n349), .Q(\Reg_File[13][0] ) );
  SDFFRQX2M \Reg_File_reg[9][7]  ( .D(n262), .SI(\Reg_File[9][6] ), .SE(n371), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][7] ) );
  SDFFRQX2M \Reg_File_reg[9][6]  ( .D(n261), .SI(\Reg_File[9][5] ), .SE(n370), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][6] ) );
  SDFFRQX2M \Reg_File_reg[9][5]  ( .D(n260), .SI(\Reg_File[9][4] ), .SE(n369), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][5] ) );
  SDFFRQX2M \Reg_File_reg[9][4]  ( .D(n259), .SI(\Reg_File[9][3] ), .SE(n368), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][4] ) );
  SDFFRQX2M \Reg_File_reg[9][3]  ( .D(n258), .SI(\Reg_File[9][2] ), .SE(n371), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][3] ) );
  SDFFRQX2M \Reg_File_reg[9][2]  ( .D(n257), .SI(\Reg_File[9][1] ), .SE(n370), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[9][2] ) );
  SDFFRQX2M \Reg_File_reg[9][1]  ( .D(n256), .SI(\Reg_File[9][0] ), .SE(n369), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[9][1] ) );
  SDFFRQX2M \Reg_File_reg[9][0]  ( .D(n255), .SI(\Reg_File[8][7] ), .SE(n368), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[9][0] ) );
  SDFFRQX2M \Reg_File_reg[5][7]  ( .D(n230), .SI(\Reg_File[5][6] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[5][7] ) );
  SDFFRQX2M \Reg_File_reg[5][6]  ( .D(n229), .SI(\Reg_File[5][5] ), .SE(n370), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][6] ) );
  SDFFRQX2M \Reg_File_reg[5][5]  ( .D(n228), .SI(\Reg_File[5][4] ), .SE(n369), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][5] ) );
  SDFFRQX2M \Reg_File_reg[5][4]  ( .D(n227), .SI(\Reg_File[5][3] ), .SE(n368), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][4] ) );
  SDFFRQX2M \Reg_File_reg[5][3]  ( .D(n226), .SI(\Reg_File[5][2] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][3] ) );
  SDFFRQX2M \Reg_File_reg[5][2]  ( .D(n225), .SI(\Reg_File[5][1] ), .SE(n370), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][2] ) );
  SDFFRQX2M \Reg_File_reg[5][1]  ( .D(n224), .SI(\Reg_File[5][0] ), .SE(n369), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][1] ) );
  SDFFRQX2M \Reg_File_reg[5][0]  ( .D(n223), .SI(\Reg_File[4][7] ), .SE(n368), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[5][0] ) );
  SDFFRQX2M \Reg_File_reg[15][7]  ( .D(n310), .SI(\Reg_File[15][6] ), .SE(n371), .CK(CLK), .RN(n341), .Q(\Reg_File[15][7] ) );
  SDFFRQX2M \Reg_File_reg[15][6]  ( .D(n309), .SI(\Reg_File[15][5] ), .SE(n370), .CK(CLK), .RN(n350), .Q(\Reg_File[15][6] ) );
  SDFFRQX2M \Reg_File_reg[15][5]  ( .D(n308), .SI(\Reg_File[15][4] ), .SE(n369), .CK(CLK), .RN(n350), .Q(\Reg_File[15][5] ) );
  SDFFRQX2M \Reg_File_reg[15][4]  ( .D(n307), .SI(\Reg_File[15][3] ), .SE(n368), .CK(CLK), .RN(n350), .Q(\Reg_File[15][4] ) );
  SDFFRQX2M \Reg_File_reg[15][3]  ( .D(n306), .SI(\Reg_File[15][2] ), .SE(n371), .CK(CLK), .RN(n350), .Q(\Reg_File[15][3] ) );
  SDFFRQX2M \Reg_File_reg[15][2]  ( .D(n305), .SI(\Reg_File[15][1] ), .SE(n370), .CK(CLK), .RN(n350), .Q(\Reg_File[15][2] ) );
  SDFFRQX2M \Reg_File_reg[15][1]  ( .D(n304), .SI(\Reg_File[15][0] ), .SE(n369), .CK(CLK), .RN(n350), .Q(\Reg_File[15][1] ) );
  SDFFRQX2M \Reg_File_reg[15][0]  ( .D(n303), .SI(test_si3), .SE(n368), .CK(
        CLK), .RN(n350), .Q(\Reg_File[15][0] ) );
  SDFFRQX2M \Reg_File_reg[11][7]  ( .D(n278), .SI(\Reg_File[11][6] ), .SE(n371), .CK(CLK), .RN(n348), .Q(\Reg_File[11][7] ) );
  SDFFRQX2M \Reg_File_reg[11][6]  ( .D(n277), .SI(\Reg_File[11][5] ), .SE(n370), .CK(CLK), .RN(n348), .Q(\Reg_File[11][6] ) );
  SDFFRQX2M \Reg_File_reg[11][5]  ( .D(n276), .SI(\Reg_File[11][4] ), .SE(n369), .CK(CLK), .RN(n348), .Q(\Reg_File[11][5] ) );
  SDFFRQX2M \Reg_File_reg[11][4]  ( .D(n275), .SI(\Reg_File[11][3] ), .SE(n368), .CK(CLK), .RN(n348), .Q(\Reg_File[11][4] ) );
  SDFFRQX2M \Reg_File_reg[11][3]  ( .D(n274), .SI(\Reg_File[11][2] ), .SE(n371), .CK(CLK), .RN(n348), .Q(\Reg_File[11][3] ) );
  SDFFRQX2M \Reg_File_reg[11][2]  ( .D(n273), .SI(\Reg_File[11][1] ), .SE(n370), .CK(CLK), .RN(n348), .Q(\Reg_File[11][2] ) );
  SDFFRQX2M \Reg_File_reg[11][1]  ( .D(n272), .SI(\Reg_File[11][0] ), .SE(n369), .CK(CLK), .RN(n348), .Q(\Reg_File[11][1] ) );
  SDFFRQX2M \Reg_File_reg[11][0]  ( .D(n271), .SI(\Reg_File[10][7] ), .SE(n368), .CK(CLK), .RN(n348), .Q(\Reg_File[11][0] ) );
  SDFFRQX2M \Reg_File_reg[7][7]  ( .D(n246), .SI(\Reg_File[7][6] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[7][7] ) );
  SDFFRQX2M \Reg_File_reg[7][6]  ( .D(n245), .SI(\Reg_File[7][5] ), .SE(n370), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[7][6] ) );
  SDFFRQX2M \Reg_File_reg[7][5]  ( .D(n244), .SI(\Reg_File[7][4] ), .SE(n369), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[7][5] ) );
  SDFFRQX2M \Reg_File_reg[7][4]  ( .D(n243), .SI(\Reg_File[7][3] ), .SE(n368), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[7][4] ) );
  SDFFRQX2M \Reg_File_reg[7][3]  ( .D(n242), .SI(\Reg_File[7][2] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[7][3] ) );
  SDFFRQX2M \Reg_File_reg[7][2]  ( .D(n241), .SI(\Reg_File[7][1] ), .SE(n370), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[7][2] ) );
  SDFFRQX2M \Reg_File_reg[7][1]  ( .D(n240), .SI(\Reg_File[7][0] ), .SE(n369), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[7][1] ) );
  SDFFRQX2M \Reg_File_reg[7][0]  ( .D(n239), .SI(\Reg_File[6][7] ), .SE(n368), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[7][0] ) );
  SDFFRQX2M \Reg_File_reg[14][7]  ( .D(n302), .SI(\Reg_File[14][6] ), .SE(n371), .CK(CLK), .RN(n350), .Q(\Reg_File[14][7] ) );
  SDFFRQX2M \Reg_File_reg[14][6]  ( .D(n301), .SI(\Reg_File[14][5] ), .SE(n370), .CK(CLK), .RN(n350), .Q(\Reg_File[14][6] ) );
  SDFFRQX2M \Reg_File_reg[14][5]  ( .D(n300), .SI(\Reg_File[14][4] ), .SE(n369), .CK(CLK), .RN(n350), .Q(\Reg_File[14][5] ) );
  SDFFRQX2M \Reg_File_reg[14][4]  ( .D(n299), .SI(\Reg_File[14][3] ), .SE(n368), .CK(CLK), .RN(n350), .Q(\Reg_File[14][4] ) );
  SDFFRQX2M \Reg_File_reg[14][3]  ( .D(n298), .SI(\Reg_File[14][2] ), .SE(n371), .CK(CLK), .RN(n349), .Q(\Reg_File[14][3] ) );
  SDFFRQX2M \Reg_File_reg[14][2]  ( .D(n297), .SI(\Reg_File[14][1] ), .SE(n370), .CK(CLK), .RN(n349), .Q(\Reg_File[14][2] ) );
  SDFFRQX2M \Reg_File_reg[14][1]  ( .D(n296), .SI(\Reg_File[14][0] ), .SE(n369), .CK(CLK), .RN(n349), .Q(\Reg_File[14][1] ) );
  SDFFRQX2M \Reg_File_reg[14][0]  ( .D(n295), .SI(\Reg_File[13][7] ), .SE(n368), .CK(CLK), .RN(n349), .Q(\Reg_File[14][0] ) );
  SDFFRQX2M \Reg_File_reg[10][7]  ( .D(n270), .SI(\Reg_File[10][6] ), .SE(n371), .CK(CLK), .RN(n347), .Q(\Reg_File[10][7] ) );
  SDFFRQX2M \Reg_File_reg[10][6]  ( .D(n269), .SI(\Reg_File[10][5] ), .SE(n370), .CK(CLK), .RN(n347), .Q(\Reg_File[10][6] ) );
  SDFFRQX2M \Reg_File_reg[10][5]  ( .D(n268), .SI(\Reg_File[10][4] ), .SE(n369), .CK(CLK), .RN(n347), .Q(\Reg_File[10][5] ) );
  SDFFRQX2M \Reg_File_reg[10][4]  ( .D(n267), .SI(\Reg_File[10][3] ), .SE(n368), .CK(CLK), .RN(n347), .Q(\Reg_File[10][4] ) );
  SDFFRQX2M \Reg_File_reg[10][3]  ( .D(n266), .SI(\Reg_File[10][2] ), .SE(n371), .CK(CLK), .RN(n347), .Q(\Reg_File[10][3] ) );
  SDFFRQX2M \Reg_File_reg[10][2]  ( .D(n265), .SI(\Reg_File[10][1] ), .SE(n370), .CK(CLK), .RN(n347), .Q(\Reg_File[10][2] ) );
  SDFFRQX2M \Reg_File_reg[10][1]  ( .D(n264), .SI(\Reg_File[10][0] ), .SE(n369), .CK(CLK), .RN(n347), .Q(\Reg_File[10][1] ) );
  SDFFRQX2M \Reg_File_reg[10][0]  ( .D(n263), .SI(\Reg_File[9][7] ), .SE(n368), 
        .CK(CLK), .RN(n347), .Q(\Reg_File[10][0] ) );
  SDFFRQX2M \Reg_File_reg[6][7]  ( .D(n238), .SI(\Reg_File[6][6] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][7] ) );
  SDFFRQX2M \Reg_File_reg[6][6]  ( .D(n237), .SI(\Reg_File[6][5] ), .SE(n370), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][6] ) );
  SDFFRQX2M \Reg_File_reg[6][5]  ( .D(n236), .SI(\Reg_File[6][4] ), .SE(n369), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][5] ) );
  SDFFRQX2M \Reg_File_reg[6][4]  ( .D(n235), .SI(\Reg_File[6][3] ), .SE(n368), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][4] ) );
  SDFFRQX2M \Reg_File_reg[6][3]  ( .D(n234), .SI(\Reg_File[6][2] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][3] ) );
  SDFFRQX2M \Reg_File_reg[6][2]  ( .D(n233), .SI(\Reg_File[6][1] ), .SE(n370), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][2] ) );
  SDFFRQX2M \Reg_File_reg[6][1]  ( .D(n232), .SI(\Reg_File[6][0] ), .SE(n369), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][1] ) );
  SDFFRQX2M \Reg_File_reg[6][0]  ( .D(n231), .SI(\Reg_File[5][7] ), .SE(n368), 
        .CK(CLK), .RN(n345), .Q(\Reg_File[6][0] ) );
  SDFFRQX2M \Reg_File_reg[12][7]  ( .D(n286), .SI(\Reg_File[12][6] ), .SE(n371), .CK(CLK), .RN(n349), .Q(\Reg_File[12][7] ) );
  SDFFRQX2M \Reg_File_reg[12][6]  ( .D(n285), .SI(\Reg_File[12][5] ), .SE(n370), .CK(CLK), .RN(n349), .Q(\Reg_File[12][6] ) );
  SDFFRQX2M \Reg_File_reg[12][5]  ( .D(n284), .SI(\Reg_File[12][4] ), .SE(n369), .CK(CLK), .RN(n348), .Q(\Reg_File[12][5] ) );
  SDFFRQX2M \Reg_File_reg[12][4]  ( .D(n283), .SI(\Reg_File[12][3] ), .SE(n368), .CK(CLK), .RN(n348), .Q(\Reg_File[12][4] ) );
  SDFFRQX2M \Reg_File_reg[12][3]  ( .D(n282), .SI(\Reg_File[12][2] ), .SE(n371), .CK(CLK), .RN(n348), .Q(\Reg_File[12][3] ) );
  SDFFRQX2M \Reg_File_reg[12][2]  ( .D(n281), .SI(\Reg_File[12][1] ), .SE(n370), .CK(CLK), .RN(n348), .Q(\Reg_File[12][2] ) );
  SDFFRQX2M \Reg_File_reg[12][1]  ( .D(n280), .SI(\Reg_File[12][0] ), .SE(n369), .CK(CLK), .RN(n348), .Q(\Reg_File[12][1] ) );
  SDFFRQX2M \Reg_File_reg[12][0]  ( .D(n279), .SI(\Reg_File[11][7] ), .SE(n368), .CK(CLK), .RN(n348), .Q(\Reg_File[12][0] ) );
  SDFFRQX2M \Reg_File_reg[8][7]  ( .D(n254), .SI(\Reg_File[8][6] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][7] ) );
  SDFFRQX2M \Reg_File_reg[8][6]  ( .D(n253), .SI(\Reg_File[8][5] ), .SE(n370), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][6] ) );
  SDFFRQX2M \Reg_File_reg[8][5]  ( .D(n252), .SI(\Reg_File[8][4] ), .SE(n369), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][5] ) );
  SDFFRQX2M \Reg_File_reg[8][4]  ( .D(n251), .SI(\Reg_File[8][3] ), .SE(n368), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][4] ) );
  SDFFRQX2M \Reg_File_reg[8][3]  ( .D(n250), .SI(\Reg_File[8][2] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][3] ) );
  SDFFRQX2M \Reg_File_reg[8][2]  ( .D(n249), .SI(\Reg_File[8][1] ), .SE(n370), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][2] ) );
  SDFFRQX2M \Reg_File_reg[8][1]  ( .D(n248), .SI(\Reg_File[8][0] ), .SE(n369), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][1] ) );
  SDFFRQX2M \Reg_File_reg[8][0]  ( .D(n247), .SI(\Reg_File[7][7] ), .SE(n368), 
        .CK(CLK), .RN(n346), .Q(\Reg_File[8][0] ) );
  SDFFRQX2M \Reg_File_reg[4][7]  ( .D(n222), .SI(\Reg_File[4][6] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][7] ) );
  SDFFRQX2M \Reg_File_reg[4][6]  ( .D(n221), .SI(\Reg_File[4][5] ), .SE(n370), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][6] ) );
  SDFFRQX2M \Reg_File_reg[4][5]  ( .D(n220), .SI(\Reg_File[4][4] ), .SE(n369), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][5] ) );
  SDFFRQX2M \Reg_File_reg[4][4]  ( .D(n219), .SI(\Reg_File[4][3] ), .SE(n368), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][4] ) );
  SDFFRQX2M \Reg_File_reg[4][3]  ( .D(n218), .SI(\Reg_File[4][2] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][3] ) );
  SDFFRQX2M \Reg_File_reg[4][2]  ( .D(n217), .SI(test_si2), .SE(n370), .CK(CLK), .RN(n344), .Q(\Reg_File[4][2] ) );
  SDFFRQX2M \Reg_File_reg[4][1]  ( .D(n216), .SI(\Reg_File[4][0] ), .SE(n369), 
        .CK(CLK), .RN(n344), .Q(\Reg_File[4][1] ) );
  SDFFRQX2M \Reg_File_reg[4][0]  ( .D(n215), .SI(Reg3[7]), .SE(n368), .CK(CLK), 
        .RN(n343), .Q(\Reg_File[4][0] ) );
  SDFFRQX2M \Reg_File_reg[3][0]  ( .D(n207), .SI(Reg2[7]), .SE(n371), .CK(CLK), 
        .RN(n343), .Q(Reg3[0]) );
  SDFFRQX2M \Reg_File_reg[2][1]  ( .D(n200), .SI(Reg2[0]), .SE(n370), .CK(CLK), 
        .RN(n342), .Q(Reg2[1]) );
  SDFFRQX2M \Reg_File_reg[2][0]  ( .D(n199), .SI(Reg1[7]), .SE(n369), .CK(CLK), 
        .RN(n342), .Q(Reg2[0]) );
  SDFFRQX2M RdData_Valid_reg ( .D(N59), .SI(test_si1), .SE(n368), .CK(CLK), 
        .RN(n345), .Q(RdData_Valid) );
  SDFFRQX2M \Reg_File_reg[3][7]  ( .D(n214), .SI(Reg3[6]), .SE(n371), .CK(CLK), 
        .RN(n343), .Q(Reg3[7]) );
  SDFFRQX2M \Reg_File_reg[3][6]  ( .D(n213), .SI(Reg3[5]), .SE(n370), .CK(CLK), 
        .RN(n343), .Q(Reg3[6]) );
  SDFFSQX2M \Reg_File_reg[3][5]  ( .D(n212), .SI(Reg3[4]), .SE(test_se), .CK(
        CLK), .SN(n341), .Q(Reg3[5]) );
  SDFFRQX2M \Reg_File_reg[3][2]  ( .D(n209), .SI(Reg3[1]), .SE(n369), .CK(CLK), 
        .RN(n343), .Q(Reg3[2]) );
  SDFFRQX2M \Reg_File_reg[3][3]  ( .D(n210), .SI(Reg3[2]), .SE(n368), .CK(CLK), 
        .RN(n343), .Q(Reg3[3]) );
  SDFFRQX2M \Reg_File_reg[3][4]  ( .D(n211), .SI(Reg3[3]), .SE(n371), .CK(CLK), 
        .RN(n343), .Q(Reg3[4]) );
  SDFFRQX2M \Reg_File_reg[3][1]  ( .D(n208), .SI(Reg3[0]), .SE(n370), .CK(CLK), 
        .RN(n343), .Q(Reg3[1]) );
  SDFFRQX2M \Reg_File_reg[2][4]  ( .D(n203), .SI(Reg2[3]), .SE(n369), .CK(CLK), 
        .RN(n343), .Q(Reg2[4]) );
  SDFFRQX2M \Reg_File_reg[2][2]  ( .D(n201), .SI(Reg2[1]), .SE(n368), .CK(CLK), 
        .RN(n343), .Q(Reg2[2]) );
  SDFFRQX2M \Reg_File_reg[2][3]  ( .D(n202), .SI(Reg2[2]), .SE(n371), .CK(CLK), 
        .RN(n343), .Q(Reg2[3]) );
  SDFFRQX2M \Reg_File_reg[2][5]  ( .D(n204), .SI(Reg2[4]), .SE(n370), .CK(CLK), 
        .RN(n343), .Q(Reg2[5]) );
  SDFFRQX2M \Reg_File_reg[2][6]  ( .D(n205), .SI(Reg2[5]), .SE(n369), .CK(CLK), 
        .RN(n343), .Q(Reg2[6]) );
  SDFFRQX2M \Reg_File_reg[1][1]  ( .D(n192), .SI(Reg1[0]), .SE(n368), .CK(CLK), 
        .RN(n342), .Q(Reg1[1]) );
  SDFFRQX2M \Reg_File_reg[0][5]  ( .D(n188), .SI(Reg0[4]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(Reg0[5]) );
  SDFFRQX2M \Reg_File_reg[0][4]  ( .D(n187), .SI(Reg0[3]), .SE(n370), .CK(CLK), 
        .RN(n342), .Q(Reg0[4]) );
  SDFFRQX2M \Reg_File_reg[0][3]  ( .D(n186), .SI(Reg0[2]), .SE(n369), .CK(CLK), 
        .RN(n342), .Q(Reg0[3]) );
  SDFFRQX2M \Reg_File_reg[0][2]  ( .D(n185), .SI(Reg0[1]), .SE(n368), .CK(CLK), 
        .RN(n341), .Q(Reg0[2]) );
  SDFFRQX2M \Reg_File_reg[1][0]  ( .D(n191), .SI(Reg0[7]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(Reg1[0]) );
  SDFFRQX2M \Reg_File_reg[1][5]  ( .D(n196), .SI(Reg1[4]), .SE(n370), .CK(CLK), 
        .RN(n343), .Q(Reg1[5]) );
  SDFFRQX2M \Reg_File_reg[1][4]  ( .D(n195), .SI(Reg1[3]), .SE(n369), .CK(CLK), 
        .RN(n342), .Q(Reg1[4]) );
  SDFFRQX2M \Reg_File_reg[1][3]  ( .D(n194), .SI(Reg1[2]), .SE(n368), .CK(CLK), 
        .RN(n342), .Q(Reg1[3]) );
  SDFFRQX2M \Reg_File_reg[1][2]  ( .D(n193), .SI(Reg1[1]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(Reg1[2]) );
  SDFFRQX2M \Reg_File_reg[1][6]  ( .D(n197), .SI(Reg1[5]), .SE(n370), .CK(CLK), 
        .RN(n342), .Q(Reg1[6]) );
  SDFFRQX2M \Reg_File_reg[0][6]  ( .D(n189), .SI(Reg0[5]), .SE(n369), .CK(CLK), 
        .RN(n342), .Q(Reg0[6]) );
  SDFFRQX2M \Reg_File_reg[0][1]  ( .D(n184), .SI(Reg0[0]), .SE(n368), .CK(CLK), 
        .RN(n341), .Q(Reg0[1]) );
  SDFFRQX2M \Reg_File_reg[0][0]  ( .D(n183), .SI(RdData[7]), .SE(n371), .CK(
        CLK), .RN(n341), .Q(Reg0[0]) );
  SDFFRQX2M \Reg_File_reg[1][7]  ( .D(n198), .SI(Reg1[6]), .SE(n370), .CK(CLK), 
        .RN(n342), .Q(Reg1[7]) );
  SDFFRQX2M \Reg_File_reg[0][7]  ( .D(n190), .SI(Reg0[6]), .SE(n369), .CK(CLK), 
        .RN(n342), .Q(Reg0[7]) );
  SDFFSQX1M \Reg_File_reg[2][7]  ( .D(n206), .SI(Reg2[6]), .SE(n368), .CK(CLK), 
        .SN(RST), .Q(Reg2[7]) );
  NOR2X2M U141 ( .A(N11), .B(N12), .Y(n150) );
  NOR2BX2M U142 ( .AN(N12), .B(N11), .Y(n158) );
  NOR2BX2M U143 ( .AN(N12), .B(n340), .Y(n161) );
  NOR2X2M U144 ( .A(n340), .B(N12), .Y(n155) );
  INVX2M U145 ( .A(n336), .Y(n337) );
  INVX2M U146 ( .A(n334), .Y(n335) );
  INVX2M U147 ( .A(n336), .Y(n338) );
  BUFX2M U148 ( .A(n339), .Y(n336) );
  BUFX2M U149 ( .A(n340), .Y(n334) );
  BUFX2M U150 ( .A(n355), .Y(n341) );
  BUFX2M U151 ( .A(n355), .Y(n342) );
  BUFX2M U152 ( .A(n354), .Y(n343) );
  BUFX2M U153 ( .A(n354), .Y(n344) );
  BUFX2M U154 ( .A(n353), .Y(n345) );
  BUFX2M U155 ( .A(n353), .Y(n346) );
  BUFX2M U156 ( .A(n352), .Y(n347) );
  BUFX2M U157 ( .A(n352), .Y(n348) );
  BUFX2M U158 ( .A(n351), .Y(n349) );
  BUFX2M U159 ( .A(n351), .Y(n350) );
  NOR2BX2M U160 ( .AN(n162), .B(N10), .Y(n151) );
  NOR2BX2M U161 ( .AN(n162), .B(n339), .Y(n153) );
  NAND2X2M U162 ( .A(n155), .B(n151), .Y(n154) );
  NAND2X2M U163 ( .A(n155), .B(n153), .Y(n156) );
  NOR2BX2M U164 ( .AN(n173), .B(N10), .Y(n165) );
  NOR2BX2M U165 ( .AN(n173), .B(n339), .Y(n167) );
  NAND2X2M U166 ( .A(n153), .B(n150), .Y(n152) );
  NAND2X2M U167 ( .A(n165), .B(n150), .Y(n164) );
  NAND2X2M U168 ( .A(n167), .B(n150), .Y(n166) );
  NAND2X2M U169 ( .A(n165), .B(n155), .Y(n168) );
  NAND2X2M U170 ( .A(n167), .B(n155), .Y(n169) );
  NAND2X2M U171 ( .A(n158), .B(n151), .Y(n157) );
  NAND2X2M U172 ( .A(n158), .B(n153), .Y(n159) );
  NAND2X2M U173 ( .A(n161), .B(n151), .Y(n160) );
  NAND2X2M U174 ( .A(n161), .B(n153), .Y(n163) );
  NAND2X2M U175 ( .A(n165), .B(n158), .Y(n170) );
  NAND2X2M U176 ( .A(n167), .B(n158), .Y(n171) );
  NAND2X2M U177 ( .A(n165), .B(n161), .Y(n172) );
  NAND2X2M U178 ( .A(n167), .B(n161), .Y(n174) );
  NAND2X2M U179 ( .A(n150), .B(n151), .Y(n149) );
  BUFX2M U180 ( .A(RST), .Y(n354) );
  BUFX2M U181 ( .A(RST), .Y(n353) );
  BUFX2M U182 ( .A(RST), .Y(n352) );
  BUFX2M U183 ( .A(RST), .Y(n351) );
  BUFX2M U184 ( .A(RST), .Y(n355) );
  NOR2BX2M U185 ( .AN(WrEn), .B(RdEn), .Y(n148) );
  OAI2BB2X1M U186 ( .B0(n362), .B1(n154), .A0N(Reg2[7]), .A1N(n154), .Y(n206)
         );
  OAI2BB2X1M U187 ( .B0(n363), .B1(n156), .A0N(Reg3[5]), .A1N(n156), .Y(n212)
         );
  NOR2BX2M U188 ( .AN(n148), .B(N13), .Y(n162) );
  MX4X1M U189 ( .A(Reg0[0]), .B(Reg1[0]), .C(Reg2[0]), .D(Reg3[0]), .S0(N10), 
        .S1(N11), .Y(n142) );
  MX4X1M U190 ( .A(Reg0[1]), .B(Reg1[1]), .C(Reg2[1]), .D(Reg3[1]), .S0(n337), 
        .S1(N11), .Y(n146) );
  MX4X1M U191 ( .A(Reg0[5]), .B(Reg1[5]), .C(Reg2[5]), .D(Reg3[5]), .S0(n338), 
        .S1(N11), .Y(n325) );
  MX4X1M U192 ( .A(Reg0[2]), .B(Reg1[2]), .C(Reg2[2]), .D(Reg3[2]), .S0(n337), 
        .S1(n335), .Y(n313) );
  MX4X1M U193 ( .A(Reg0[3]), .B(Reg1[3]), .C(Reg2[3]), .D(Reg3[3]), .S0(n337), 
        .S1(n335), .Y(n317) );
  MX4X1M U194 ( .A(Reg0[6]), .B(Reg1[6]), .C(Reg2[6]), .D(Reg3[6]), .S0(n338), 
        .S1(N11), .Y(n329) );
  MX4X1M U195 ( .A(Reg0[7]), .B(Reg1[7]), .C(Reg2[7]), .D(Reg3[7]), .S0(n338), 
        .S1(N11), .Y(n333) );
  MX4X1M U196 ( .A(\Reg_File[4][1] ), .B(\Reg_File[5][1] ), .C(
        \Reg_File[6][1] ), .D(\Reg_File[7][1] ), .S0(n337), .S1(N11), .Y(n145)
         );
  MX4X1M U197 ( .A(\Reg_File[4][4] ), .B(\Reg_File[5][4] ), .C(
        \Reg_File[6][4] ), .D(\Reg_File[7][4] ), .S0(n337), .S1(n335), .Y(n320) );
  MX4X1M U198 ( .A(\Reg_File[12][0] ), .B(\Reg_File[13][0] ), .C(
        \Reg_File[14][0] ), .D(\Reg_File[15][0] ), .S0(n338), .S1(N11), .Y(
        n139) );
  MX4X1M U199 ( .A(\Reg_File[12][2] ), .B(\Reg_File[13][2] ), .C(
        \Reg_File[14][2] ), .D(\Reg_File[15][2] ), .S0(n337), .S1(n335), .Y(
        n147) );
  MX4X1M U200 ( .A(\Reg_File[12][3] ), .B(\Reg_File[13][3] ), .C(
        \Reg_File[14][3] ), .D(\Reg_File[15][3] ), .S0(n337), .S1(n335), .Y(
        n314) );
  MX4X1M U201 ( .A(\Reg_File[12][4] ), .B(\Reg_File[13][4] ), .C(
        \Reg_File[14][4] ), .D(\Reg_File[15][4] ), .S0(n337), .S1(n335), .Y(
        n318) );
  MX4X1M U202 ( .A(\Reg_File[12][5] ), .B(\Reg_File[13][5] ), .C(
        \Reg_File[14][5] ), .D(\Reg_File[15][5] ), .S0(n338), .S1(N11), .Y(
        n322) );
  MX4X1M U203 ( .A(\Reg_File[12][6] ), .B(\Reg_File[13][6] ), .C(
        \Reg_File[14][6] ), .D(\Reg_File[15][6] ), .S0(n338), .S1(N11), .Y(
        n326) );
  MX4X1M U204 ( .A(\Reg_File[12][7] ), .B(\Reg_File[13][7] ), .C(
        \Reg_File[14][7] ), .D(\Reg_File[15][7] ), .S0(n338), .S1(N11), .Y(
        n330) );
  AO22X1M U205 ( .A0(RdData[0]), .A1(n148), .B0(N42), .B1(N59), .Y(n175) );
  MX4X1M U206 ( .A(n142), .B(n140), .C(n141), .D(n139), .S0(N13), .S1(N12), 
        .Y(N42) );
  MX4X1M U207 ( .A(\Reg_File[8][0] ), .B(\Reg_File[9][0] ), .C(
        \Reg_File[10][0] ), .D(\Reg_File[11][0] ), .S0(N10), .S1(N11), .Y(n140) );
  MX4X1M U208 ( .A(\Reg_File[4][0] ), .B(\Reg_File[5][0] ), .C(
        \Reg_File[6][0] ), .D(\Reg_File[7][0] ), .S0(N10), .S1(N11), .Y(n141)
         );
  AO22X1M U209 ( .A0(RdData[1]), .A1(n148), .B0(N41), .B1(N59), .Y(n176) );
  MX4X1M U210 ( .A(n146), .B(n144), .C(n145), .D(n143), .S0(N13), .S1(N12), 
        .Y(N41) );
  MX4X1M U211 ( .A(\Reg_File[8][1] ), .B(\Reg_File[9][1] ), .C(
        \Reg_File[10][1] ), .D(\Reg_File[11][1] ), .S0(N10), .S1(N11), .Y(n144) );
  MX4X1M U212 ( .A(\Reg_File[12][1] ), .B(\Reg_File[13][1] ), .C(
        \Reg_File[14][1] ), .D(\Reg_File[15][1] ), .S0(n337), .S1(n335), .Y(
        n143) );
  AO22X1M U213 ( .A0(RdData[2]), .A1(n148), .B0(N40), .B1(N59), .Y(n177) );
  MX4X1M U214 ( .A(n313), .B(n311), .C(n312), .D(n147), .S0(N13), .S1(N12), 
        .Y(N40) );
  MX4X1M U215 ( .A(\Reg_File[8][2] ), .B(\Reg_File[9][2] ), .C(
        \Reg_File[10][2] ), .D(\Reg_File[11][2] ), .S0(n337), .S1(n335), .Y(
        n311) );
  MX4X1M U216 ( .A(\Reg_File[4][2] ), .B(\Reg_File[5][2] ), .C(
        \Reg_File[6][2] ), .D(\Reg_File[7][2] ), .S0(n337), .S1(n335), .Y(n312) );
  AO22X1M U217 ( .A0(RdData[3]), .A1(n148), .B0(N39), .B1(N59), .Y(n178) );
  MX4X1M U218 ( .A(n317), .B(n315), .C(n316), .D(n314), .S0(N13), .S1(N12), 
        .Y(N39) );
  MX4X1M U219 ( .A(\Reg_File[8][3] ), .B(\Reg_File[9][3] ), .C(
        \Reg_File[10][3] ), .D(\Reg_File[11][3] ), .S0(n337), .S1(n335), .Y(
        n315) );
  MX4X1M U220 ( .A(\Reg_File[4][3] ), .B(\Reg_File[5][3] ), .C(
        \Reg_File[6][3] ), .D(\Reg_File[7][3] ), .S0(n337), .S1(n335), .Y(n316) );
  AO22X1M U221 ( .A0(RdData[4]), .A1(n148), .B0(N38), .B1(N59), .Y(n179) );
  MX4X1M U222 ( .A(n321), .B(n319), .C(n320), .D(n318), .S0(N13), .S1(N12), 
        .Y(N38) );
  MX4X1M U223 ( .A(Reg0[4]), .B(Reg1[4]), .C(Reg2[4]), .D(Reg3[4]), .S0(n338), 
        .S1(n335), .Y(n321) );
  MX4X1M U224 ( .A(\Reg_File[8][4] ), .B(\Reg_File[9][4] ), .C(
        \Reg_File[10][4] ), .D(\Reg_File[11][4] ), .S0(n337), .S1(n335), .Y(
        n319) );
  AO22X1M U225 ( .A0(RdData[5]), .A1(n148), .B0(N37), .B1(N59), .Y(n180) );
  MX4X1M U226 ( .A(n325), .B(n323), .C(n324), .D(n322), .S0(N13), .S1(N12), 
        .Y(N37) );
  MX4X1M U227 ( .A(\Reg_File[8][5] ), .B(\Reg_File[9][5] ), .C(
        \Reg_File[10][5] ), .D(\Reg_File[11][5] ), .S0(n338), .S1(N11), .Y(
        n323) );
  MX4X1M U228 ( .A(\Reg_File[4][5] ), .B(\Reg_File[5][5] ), .C(
        \Reg_File[6][5] ), .D(\Reg_File[7][5] ), .S0(n338), .S1(N11), .Y(n324)
         );
  AO22X1M U229 ( .A0(RdData[6]), .A1(n148), .B0(N36), .B1(N59), .Y(n181) );
  MX4X1M U230 ( .A(n329), .B(n327), .C(n328), .D(n326), .S0(N13), .S1(N12), 
        .Y(N36) );
  MX4X1M U231 ( .A(\Reg_File[8][6] ), .B(\Reg_File[9][6] ), .C(
        \Reg_File[10][6] ), .D(\Reg_File[11][6] ), .S0(n338), .S1(N11), .Y(
        n327) );
  MX4X1M U232 ( .A(\Reg_File[4][6] ), .B(\Reg_File[5][6] ), .C(
        \Reg_File[6][6] ), .D(\Reg_File[7][6] ), .S0(n338), .S1(N11), .Y(n328)
         );
  AO22X1M U233 ( .A0(RdData[7]), .A1(n148), .B0(N35), .B1(N59), .Y(n182) );
  MX4X1M U234 ( .A(n333), .B(n331), .C(n332), .D(n330), .S0(N13), .S1(N12), 
        .Y(N35) );
  MX4X1M U235 ( .A(\Reg_File[8][7] ), .B(\Reg_File[9][7] ), .C(
        \Reg_File[10][7] ), .D(\Reg_File[11][7] ), .S0(n338), .S1(N11), .Y(
        n331) );
  MX4X1M U236 ( .A(\Reg_File[4][7] ), .B(\Reg_File[5][7] ), .C(
        \Reg_File[6][7] ), .D(\Reg_File[7][7] ), .S0(n338), .S1(N11), .Y(n332)
         );
  INVX2M U237 ( .A(N11), .Y(n340) );
  INVX2M U238 ( .A(N10), .Y(n339) );
  NOR2BX2M U239 ( .AN(RdEn), .B(WrEn), .Y(N59) );
  INVX2M U240 ( .A(WrData[0]), .Y(n361) );
  INVX2M U241 ( .A(WrData[1]), .Y(n360) );
  INVX2M U242 ( .A(WrData[2]), .Y(n359) );
  INVX2M U243 ( .A(WrData[3]), .Y(n358) );
  INVX2M U244 ( .A(WrData[4]), .Y(n357) );
  INVX2M U245 ( .A(WrData[5]), .Y(n363) );
  INVX2M U246 ( .A(WrData[6]), .Y(n356) );
  INVX2M U247 ( .A(WrData[7]), .Y(n362) );
  OAI2BB2X1M U248 ( .B0(n149), .B1(n361), .A0N(Reg0[0]), .A1N(n149), .Y(n183)
         );
  OAI2BB2X1M U249 ( .B0(n149), .B1(n360), .A0N(Reg0[1]), .A1N(n149), .Y(n184)
         );
  OAI2BB2X1M U250 ( .B0(n149), .B1(n359), .A0N(Reg0[2]), .A1N(n149), .Y(n185)
         );
  OAI2BB2X1M U251 ( .B0(n149), .B1(n358), .A0N(Reg0[3]), .A1N(n149), .Y(n186)
         );
  OAI2BB2X1M U252 ( .B0(n149), .B1(n357), .A0N(Reg0[4]), .A1N(n149), .Y(n187)
         );
  OAI2BB2X1M U253 ( .B0(n149), .B1(n363), .A0N(Reg0[5]), .A1N(n149), .Y(n188)
         );
  OAI2BB2X1M U254 ( .B0(n149), .B1(n356), .A0N(Reg0[6]), .A1N(n149), .Y(n189)
         );
  OAI2BB2X1M U255 ( .B0(n149), .B1(n362), .A0N(Reg0[7]), .A1N(n149), .Y(n190)
         );
  OAI2BB2X1M U256 ( .B0(n361), .B1(n152), .A0N(Reg1[0]), .A1N(n152), .Y(n191)
         );
  OAI2BB2X1M U257 ( .B0(n360), .B1(n152), .A0N(Reg1[1]), .A1N(n152), .Y(n192)
         );
  OAI2BB2X1M U258 ( .B0(n359), .B1(n152), .A0N(Reg1[2]), .A1N(n152), .Y(n193)
         );
  OAI2BB2X1M U259 ( .B0(n358), .B1(n152), .A0N(Reg1[3]), .A1N(n152), .Y(n194)
         );
  OAI2BB2X1M U260 ( .B0(n357), .B1(n152), .A0N(Reg1[4]), .A1N(n152), .Y(n195)
         );
  OAI2BB2X1M U261 ( .B0(n363), .B1(n152), .A0N(Reg1[5]), .A1N(n152), .Y(n196)
         );
  OAI2BB2X1M U262 ( .B0(n356), .B1(n152), .A0N(Reg1[6]), .A1N(n152), .Y(n197)
         );
  OAI2BB2X1M U263 ( .B0(n362), .B1(n152), .A0N(Reg1[7]), .A1N(n152), .Y(n198)
         );
  OAI2BB2X1M U264 ( .B0(n361), .B1(n157), .A0N(\Reg_File[4][0] ), .A1N(n157), 
        .Y(n215) );
  OAI2BB2X1M U265 ( .B0(n360), .B1(n157), .A0N(\Reg_File[4][1] ), .A1N(n157), 
        .Y(n216) );
  OAI2BB2X1M U266 ( .B0(n359), .B1(n157), .A0N(\Reg_File[4][2] ), .A1N(n157), 
        .Y(n217) );
  OAI2BB2X1M U267 ( .B0(n358), .B1(n157), .A0N(\Reg_File[4][3] ), .A1N(n157), 
        .Y(n218) );
  OAI2BB2X1M U268 ( .B0(n357), .B1(n157), .A0N(\Reg_File[4][4] ), .A1N(n157), 
        .Y(n219) );
  OAI2BB2X1M U269 ( .B0(n363), .B1(n157), .A0N(\Reg_File[4][5] ), .A1N(n157), 
        .Y(n220) );
  OAI2BB2X1M U270 ( .B0(n356), .B1(n157), .A0N(\Reg_File[4][6] ), .A1N(n157), 
        .Y(n221) );
  OAI2BB2X1M U271 ( .B0(n362), .B1(n157), .A0N(\Reg_File[4][7] ), .A1N(n157), 
        .Y(n222) );
  OAI2BB2X1M U272 ( .B0(n361), .B1(n159), .A0N(\Reg_File[5][0] ), .A1N(n159), 
        .Y(n223) );
  OAI2BB2X1M U273 ( .B0(n360), .B1(n159), .A0N(\Reg_File[5][1] ), .A1N(n159), 
        .Y(n224) );
  OAI2BB2X1M U274 ( .B0(n359), .B1(n159), .A0N(\Reg_File[5][2] ), .A1N(n159), 
        .Y(n225) );
  OAI2BB2X1M U275 ( .B0(n358), .B1(n159), .A0N(\Reg_File[5][3] ), .A1N(n159), 
        .Y(n226) );
  OAI2BB2X1M U276 ( .B0(n357), .B1(n159), .A0N(\Reg_File[5][4] ), .A1N(n159), 
        .Y(n227) );
  OAI2BB2X1M U277 ( .B0(n363), .B1(n159), .A0N(\Reg_File[5][5] ), .A1N(n159), 
        .Y(n228) );
  OAI2BB2X1M U278 ( .B0(n356), .B1(n159), .A0N(\Reg_File[5][6] ), .A1N(n159), 
        .Y(n229) );
  OAI2BB2X1M U279 ( .B0(n362), .B1(n159), .A0N(\Reg_File[5][7] ), .A1N(n159), 
        .Y(n230) );
  OAI2BB2X1M U280 ( .B0(n361), .B1(n160), .A0N(\Reg_File[6][0] ), .A1N(n160), 
        .Y(n231) );
  OAI2BB2X1M U281 ( .B0(n360), .B1(n160), .A0N(\Reg_File[6][1] ), .A1N(n160), 
        .Y(n232) );
  OAI2BB2X1M U282 ( .B0(n359), .B1(n160), .A0N(\Reg_File[6][2] ), .A1N(n160), 
        .Y(n233) );
  OAI2BB2X1M U283 ( .B0(n358), .B1(n160), .A0N(\Reg_File[6][3] ), .A1N(n160), 
        .Y(n234) );
  OAI2BB2X1M U284 ( .B0(n357), .B1(n160), .A0N(\Reg_File[6][4] ), .A1N(n160), 
        .Y(n235) );
  OAI2BB2X1M U285 ( .B0(n363), .B1(n160), .A0N(\Reg_File[6][5] ), .A1N(n160), 
        .Y(n236) );
  OAI2BB2X1M U286 ( .B0(n356), .B1(n160), .A0N(\Reg_File[6][6] ), .A1N(n160), 
        .Y(n237) );
  OAI2BB2X1M U287 ( .B0(n362), .B1(n160), .A0N(\Reg_File[6][7] ), .A1N(n160), 
        .Y(n238) );
  OAI2BB2X1M U288 ( .B0(n361), .B1(n163), .A0N(\Reg_File[7][0] ), .A1N(n163), 
        .Y(n239) );
  OAI2BB2X1M U289 ( .B0(n360), .B1(n163), .A0N(\Reg_File[7][1] ), .A1N(n163), 
        .Y(n240) );
  OAI2BB2X1M U290 ( .B0(n359), .B1(n163), .A0N(\Reg_File[7][2] ), .A1N(n163), 
        .Y(n241) );
  OAI2BB2X1M U291 ( .B0(n358), .B1(n163), .A0N(\Reg_File[7][3] ), .A1N(n163), 
        .Y(n242) );
  OAI2BB2X1M U292 ( .B0(n357), .B1(n163), .A0N(\Reg_File[7][4] ), .A1N(n163), 
        .Y(n243) );
  OAI2BB2X1M U293 ( .B0(n363), .B1(n163), .A0N(\Reg_File[7][5] ), .A1N(n163), 
        .Y(n244) );
  OAI2BB2X1M U294 ( .B0(n356), .B1(n163), .A0N(\Reg_File[7][6] ), .A1N(n163), 
        .Y(n245) );
  OAI2BB2X1M U295 ( .B0(n362), .B1(n163), .A0N(\Reg_File[7][7] ), .A1N(n163), 
        .Y(n246) );
  OAI2BB2X1M U296 ( .B0(n361), .B1(n164), .A0N(\Reg_File[8][0] ), .A1N(n164), 
        .Y(n247) );
  OAI2BB2X1M U297 ( .B0(n360), .B1(n164), .A0N(\Reg_File[8][1] ), .A1N(n164), 
        .Y(n248) );
  OAI2BB2X1M U298 ( .B0(n359), .B1(n164), .A0N(\Reg_File[8][2] ), .A1N(n164), 
        .Y(n249) );
  OAI2BB2X1M U299 ( .B0(n358), .B1(n164), .A0N(\Reg_File[8][3] ), .A1N(n164), 
        .Y(n250) );
  OAI2BB2X1M U300 ( .B0(n357), .B1(n164), .A0N(\Reg_File[8][4] ), .A1N(n164), 
        .Y(n251) );
  OAI2BB2X1M U301 ( .B0(n363), .B1(n164), .A0N(\Reg_File[8][5] ), .A1N(n164), 
        .Y(n252) );
  OAI2BB2X1M U302 ( .B0(n356), .B1(n164), .A0N(\Reg_File[8][6] ), .A1N(n164), 
        .Y(n253) );
  OAI2BB2X1M U303 ( .B0(n362), .B1(n164), .A0N(\Reg_File[8][7] ), .A1N(n164), 
        .Y(n254) );
  OAI2BB2X1M U304 ( .B0(n361), .B1(n166), .A0N(\Reg_File[9][0] ), .A1N(n166), 
        .Y(n255) );
  OAI2BB2X1M U305 ( .B0(n360), .B1(n166), .A0N(\Reg_File[9][1] ), .A1N(n166), 
        .Y(n256) );
  OAI2BB2X1M U306 ( .B0(n359), .B1(n166), .A0N(\Reg_File[9][2] ), .A1N(n166), 
        .Y(n257) );
  OAI2BB2X1M U307 ( .B0(n358), .B1(n166), .A0N(\Reg_File[9][3] ), .A1N(n166), 
        .Y(n258) );
  OAI2BB2X1M U308 ( .B0(n357), .B1(n166), .A0N(\Reg_File[9][4] ), .A1N(n166), 
        .Y(n259) );
  OAI2BB2X1M U309 ( .B0(n363), .B1(n166), .A0N(\Reg_File[9][5] ), .A1N(n166), 
        .Y(n260) );
  OAI2BB2X1M U310 ( .B0(n356), .B1(n166), .A0N(\Reg_File[9][6] ), .A1N(n166), 
        .Y(n261) );
  OAI2BB2X1M U311 ( .B0(n362), .B1(n166), .A0N(\Reg_File[9][7] ), .A1N(n166), 
        .Y(n262) );
  OAI2BB2X1M U312 ( .B0(n361), .B1(n168), .A0N(\Reg_File[10][0] ), .A1N(n168), 
        .Y(n263) );
  OAI2BB2X1M U313 ( .B0(n360), .B1(n168), .A0N(\Reg_File[10][1] ), .A1N(n168), 
        .Y(n264) );
  OAI2BB2X1M U314 ( .B0(n359), .B1(n168), .A0N(\Reg_File[10][2] ), .A1N(n168), 
        .Y(n265) );
  OAI2BB2X1M U315 ( .B0(n358), .B1(n168), .A0N(\Reg_File[10][3] ), .A1N(n168), 
        .Y(n266) );
  OAI2BB2X1M U316 ( .B0(n357), .B1(n168), .A0N(\Reg_File[10][4] ), .A1N(n168), 
        .Y(n267) );
  OAI2BB2X1M U317 ( .B0(n363), .B1(n168), .A0N(\Reg_File[10][5] ), .A1N(n168), 
        .Y(n268) );
  OAI2BB2X1M U318 ( .B0(n356), .B1(n168), .A0N(\Reg_File[10][6] ), .A1N(n168), 
        .Y(n269) );
  OAI2BB2X1M U319 ( .B0(n362), .B1(n168), .A0N(\Reg_File[10][7] ), .A1N(n168), 
        .Y(n270) );
  OAI2BB2X1M U320 ( .B0(n361), .B1(n169), .A0N(\Reg_File[11][0] ), .A1N(n169), 
        .Y(n271) );
  OAI2BB2X1M U321 ( .B0(n360), .B1(n169), .A0N(\Reg_File[11][1] ), .A1N(n169), 
        .Y(n272) );
  OAI2BB2X1M U322 ( .B0(n359), .B1(n169), .A0N(\Reg_File[11][2] ), .A1N(n169), 
        .Y(n273) );
  OAI2BB2X1M U323 ( .B0(n358), .B1(n169), .A0N(\Reg_File[11][3] ), .A1N(n169), 
        .Y(n274) );
  OAI2BB2X1M U324 ( .B0(n357), .B1(n169), .A0N(\Reg_File[11][4] ), .A1N(n169), 
        .Y(n275) );
  OAI2BB2X1M U325 ( .B0(n363), .B1(n169), .A0N(\Reg_File[11][5] ), .A1N(n169), 
        .Y(n276) );
  OAI2BB2X1M U326 ( .B0(n356), .B1(n169), .A0N(\Reg_File[11][6] ), .A1N(n169), 
        .Y(n277) );
  OAI2BB2X1M U327 ( .B0(n362), .B1(n169), .A0N(\Reg_File[11][7] ), .A1N(n169), 
        .Y(n278) );
  OAI2BB2X1M U328 ( .B0(n361), .B1(n170), .A0N(\Reg_File[12][0] ), .A1N(n170), 
        .Y(n279) );
  OAI2BB2X1M U329 ( .B0(n360), .B1(n170), .A0N(\Reg_File[12][1] ), .A1N(n170), 
        .Y(n280) );
  OAI2BB2X1M U330 ( .B0(n359), .B1(n170), .A0N(\Reg_File[12][2] ), .A1N(n170), 
        .Y(n281) );
  OAI2BB2X1M U331 ( .B0(n358), .B1(n170), .A0N(\Reg_File[12][3] ), .A1N(n170), 
        .Y(n282) );
  OAI2BB2X1M U332 ( .B0(n357), .B1(n170), .A0N(\Reg_File[12][4] ), .A1N(n170), 
        .Y(n283) );
  OAI2BB2X1M U333 ( .B0(n363), .B1(n170), .A0N(\Reg_File[12][5] ), .A1N(n170), 
        .Y(n284) );
  OAI2BB2X1M U334 ( .B0(n356), .B1(n170), .A0N(\Reg_File[12][6] ), .A1N(n170), 
        .Y(n285) );
  OAI2BB2X1M U335 ( .B0(n362), .B1(n170), .A0N(\Reg_File[12][7] ), .A1N(n170), 
        .Y(n286) );
  OAI2BB2X1M U336 ( .B0(n361), .B1(n171), .A0N(\Reg_File[13][0] ), .A1N(n171), 
        .Y(n287) );
  OAI2BB2X1M U337 ( .B0(n360), .B1(n171), .A0N(\Reg_File[13][1] ), .A1N(n171), 
        .Y(n288) );
  OAI2BB2X1M U338 ( .B0(n359), .B1(n171), .A0N(\Reg_File[13][2] ), .A1N(n171), 
        .Y(n289) );
  OAI2BB2X1M U339 ( .B0(n358), .B1(n171), .A0N(\Reg_File[13][3] ), .A1N(n171), 
        .Y(n290) );
  OAI2BB2X1M U340 ( .B0(n357), .B1(n171), .A0N(\Reg_File[13][4] ), .A1N(n171), 
        .Y(n291) );
  OAI2BB2X1M U341 ( .B0(n363), .B1(n171), .A0N(\Reg_File[13][5] ), .A1N(n171), 
        .Y(n292) );
  OAI2BB2X1M U342 ( .B0(n356), .B1(n171), .A0N(\Reg_File[13][6] ), .A1N(n171), 
        .Y(n293) );
  OAI2BB2X1M U343 ( .B0(n362), .B1(n171), .A0N(\Reg_File[13][7] ), .A1N(n171), 
        .Y(n294) );
  OAI2BB2X1M U344 ( .B0(n361), .B1(n172), .A0N(\Reg_File[14][0] ), .A1N(n172), 
        .Y(n295) );
  OAI2BB2X1M U345 ( .B0(n360), .B1(n172), .A0N(\Reg_File[14][1] ), .A1N(n172), 
        .Y(n296) );
  OAI2BB2X1M U346 ( .B0(n359), .B1(n172), .A0N(\Reg_File[14][2] ), .A1N(n172), 
        .Y(n297) );
  OAI2BB2X1M U347 ( .B0(n358), .B1(n172), .A0N(\Reg_File[14][3] ), .A1N(n172), 
        .Y(n298) );
  OAI2BB2X1M U348 ( .B0(n357), .B1(n172), .A0N(\Reg_File[14][4] ), .A1N(n172), 
        .Y(n299) );
  OAI2BB2X1M U349 ( .B0(n363), .B1(n172), .A0N(\Reg_File[14][5] ), .A1N(n172), 
        .Y(n300) );
  OAI2BB2X1M U350 ( .B0(n356), .B1(n172), .A0N(\Reg_File[14][6] ), .A1N(n172), 
        .Y(n301) );
  OAI2BB2X1M U351 ( .B0(n362), .B1(n172), .A0N(\Reg_File[14][7] ), .A1N(n172), 
        .Y(n302) );
  OAI2BB2X1M U352 ( .B0(n361), .B1(n174), .A0N(\Reg_File[15][0] ), .A1N(n174), 
        .Y(n303) );
  OAI2BB2X1M U353 ( .B0(n360), .B1(n174), .A0N(\Reg_File[15][1] ), .A1N(n174), 
        .Y(n304) );
  OAI2BB2X1M U354 ( .B0(n359), .B1(n174), .A0N(\Reg_File[15][2] ), .A1N(n174), 
        .Y(n305) );
  OAI2BB2X1M U355 ( .B0(n358), .B1(n174), .A0N(\Reg_File[15][3] ), .A1N(n174), 
        .Y(n306) );
  OAI2BB2X1M U356 ( .B0(n357), .B1(n174), .A0N(\Reg_File[15][4] ), .A1N(n174), 
        .Y(n307) );
  OAI2BB2X1M U357 ( .B0(n363), .B1(n174), .A0N(\Reg_File[15][5] ), .A1N(n174), 
        .Y(n308) );
  OAI2BB2X1M U358 ( .B0(n356), .B1(n174), .A0N(\Reg_File[15][6] ), .A1N(n174), 
        .Y(n309) );
  OAI2BB2X1M U359 ( .B0(n362), .B1(n174), .A0N(\Reg_File[15][7] ), .A1N(n174), 
        .Y(n310) );
  OAI2BB2X1M U360 ( .B0(n361), .B1(n154), .A0N(Reg2[0]), .A1N(n154), .Y(n199)
         );
  OAI2BB2X1M U361 ( .B0(n360), .B1(n154), .A0N(Reg2[1]), .A1N(n154), .Y(n200)
         );
  OAI2BB2X1M U362 ( .B0(n359), .B1(n154), .A0N(Reg2[2]), .A1N(n154), .Y(n201)
         );
  OAI2BB2X1M U363 ( .B0(n358), .B1(n154), .A0N(Reg2[3]), .A1N(n154), .Y(n202)
         );
  OAI2BB2X1M U364 ( .B0(n357), .B1(n154), .A0N(Reg2[4]), .A1N(n154), .Y(n203)
         );
  OAI2BB2X1M U365 ( .B0(n363), .B1(n154), .A0N(Reg2[5]), .A1N(n154), .Y(n204)
         );
  OAI2BB2X1M U366 ( .B0(n356), .B1(n154), .A0N(Reg2[6]), .A1N(n154), .Y(n205)
         );
  OAI2BB2X1M U367 ( .B0(n361), .B1(n156), .A0N(Reg3[0]), .A1N(n156), .Y(n207)
         );
  OAI2BB2X1M U368 ( .B0(n360), .B1(n156), .A0N(Reg3[1]), .A1N(n156), .Y(n208)
         );
  OAI2BB2X1M U369 ( .B0(n359), .B1(n156), .A0N(Reg3[2]), .A1N(n156), .Y(n209)
         );
  OAI2BB2X1M U370 ( .B0(n358), .B1(n156), .A0N(Reg3[3]), .A1N(n156), .Y(n210)
         );
  OAI2BB2X1M U371 ( .B0(n357), .B1(n156), .A0N(Reg3[4]), .A1N(n156), .Y(n211)
         );
  OAI2BB2X1M U372 ( .B0(n356), .B1(n156), .A0N(Reg3[6]), .A1N(n156), .Y(n213)
         );
  OAI2BB2X1M U373 ( .B0(n362), .B1(n156), .A0N(Reg3[7]), .A1N(n156), .Y(n214)
         );
  AND2X2M U374 ( .A(N13), .B(n148), .Y(n173) );
  DLY1X1M U375 ( .A(test_se), .Y(n368) );
  DLY1X1M U376 ( .A(test_se), .Y(n369) );
  DLY1X1M U377 ( .A(test_se), .Y(n370) );
  DLY1X1M U378 ( .A(test_se), .Y(n371) );
endmodule


module DECODER_2x4 ( ALU_FUN, Arith_Enable, Logic_Enable, Shift_Enable, 
        CMP_Enable );
  input [1:0] ALU_FUN;
  output Arith_Enable, Logic_Enable, Shift_Enable, CMP_Enable;
  wire   n2, n1;

  NOR2X2M U3 ( .A(ALU_FUN[0]), .B(n2), .Y(Arith_Enable) );
  NOR2X2M U4 ( .A(n1), .B(n2), .Y(Shift_Enable) );
  OR2X2M U5 ( .A(Logic_Enable), .B(CMP_Enable), .Y(n2) );
  NOR2X2M U6 ( .A(n1), .B(ALU_FUN[1]), .Y(Logic_Enable) );
  NOR2BX2M U7 ( .AN(ALU_FUN[1]), .B(ALU_FUN[0]), .Y(CMP_Enable) );
  INVX2M U8 ( .A(ALU_FUN[0]), .Y(n1) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW_div_tc_0 ( a, b, 
        quotient, remainder, divide_by_0 );
  input [8:0] a;
  input [7:0] b;
  output [8:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[2][6] , \u_div/SumTmp[3][0] ,
         \u_div/SumTmp[3][1] , \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] ,
         \u_div/SumTmp[3][4] , \u_div/SumTmp[3][5] , \u_div/SumTmp[4][0] ,
         \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] , \u_div/SumTmp[4][3] ,
         \u_div/SumTmp[4][4] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[5][3] , \u_div/SumTmp[6][0] ,
         \u_div/SumTmp[6][1] , \u_div/SumTmp[6][2] , \u_div/SumTmp[7][0] ,
         \u_div/SumTmp[7][1] , \u_div/SumTmp[8][0] , \u_div/CryTmp[0][1] ,
         \u_div/CryTmp[0][2] , \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] ,
         \u_div/CryTmp[0][5] , \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] ,
         \u_div/CryTmp[1][1] , \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] ,
         \u_div/CryTmp[1][4] , \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] ,
         \u_div/CryTmp[1][7] , \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] ,
         \u_div/CryTmp[2][3] , \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] ,
         \u_div/CryTmp[2][6] , \u_div/CryTmp[2][7] , \u_div/CryTmp[3][1] ,
         \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] , \u_div/CryTmp[3][4] ,
         \u_div/CryTmp[3][5] , \u_div/CryTmp[3][6] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[4][5] , \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] ,
         \u_div/CryTmp[5][3] , \u_div/CryTmp[5][4] , \u_div/CryTmp[6][1] ,
         \u_div/CryTmp[6][2] , \u_div/CryTmp[6][3] , \u_div/CryTmp[7][1] ,
         \u_div/CryTmp[7][2] , \u_div/PartRem[1][0] , \u_div/PartRem[1][1] ,
         \u_div/PartRem[1][2] , \u_div/PartRem[1][3] , \u_div/PartRem[1][4] ,
         \u_div/PartRem[1][5] , \u_div/PartRem[1][6] , \u_div/PartRem[2][0] ,
         \u_div/PartRem[2][1] , \u_div/PartRem[2][2] , \u_div/PartRem[2][3] ,
         \u_div/PartRem[2][4] , \u_div/PartRem[2][5] , \u_div/PartRem[2][6] ,
         \u_div/PartRem[2][7] , \u_div/PartRem[3][0] , \u_div/PartRem[3][1] ,
         \u_div/PartRem[3][2] , \u_div/PartRem[3][3] , \u_div/PartRem[3][4] ,
         \u_div/PartRem[3][5] , \u_div/PartRem[3][6] , \u_div/PartRem[4][0] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[4][5] , \u_div/PartRem[5][0] ,
         \u_div/PartRem[5][1] , \u_div/PartRem[5][2] , \u_div/PartRem[5][3] ,
         \u_div/PartRem[5][4] , \u_div/PartRem[6][0] , \u_div/PartRem[6][1] ,
         \u_div/PartRem[6][2] , \u_div/PartRem[6][3] , \u_div/PartRem[7][0] ,
         \u_div/PartRem[7][1] , \u_div/PartRem[7][2] , n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20;
  wire   [8:0] \u_div/QIncCry ;
  wire   [8:0] \u_div/QInv ;
  wire   [1:0] \u_div/QAbs ;
  wire   [7:0] \u_div/BInv ;
  wire   [8:1] \u_div/AIncCry ;
  wire   [7:0] \u_div/AInv ;

  ADDHX1M \u_div/u_ha_AInc_5  ( .A(\u_div/AInv [5]), .B(\u_div/AIncCry [5]), 
        .CO(\u_div/AIncCry [6]), .S(\u_div/PartRem[6][0] ) );
  ADDHX1M \u_div/u_ha_AInc_4  ( .A(\u_div/AInv [4]), .B(\u_div/AIncCry [4]), 
        .CO(\u_div/AIncCry [5]), .S(\u_div/PartRem[5][0] ) );
  ADDHX1M \u_div/u_ha_AInc_3  ( .A(\u_div/AInv [3]), .B(\u_div/AIncCry [3]), 
        .CO(\u_div/AIncCry [4]), .S(\u_div/PartRem[4][0] ) );
  ADDHX1M \u_div/u_ha_AInc_2  ( .A(\u_div/AInv [2]), .B(\u_div/AIncCry [2]), 
        .CO(\u_div/AIncCry [3]), .S(\u_div/PartRem[3][0] ) );
  ADDHX1M \u_div/u_ha_AInc_1  ( .A(\u_div/AInv [1]), .B(\u_div/AIncCry [1]), 
        .CO(\u_div/AIncCry [2]), .S(\u_div/PartRem[2][0] ) );
  ADDHX1M \u_div/u_ha_AInc_0  ( .A(\u_div/AInv [0]), .B(a[8]), .CO(
        \u_div/AIncCry [1]), .S(\u_div/PartRem[1][0] ) );
  ADDHX1M \u_div/u_ha_AInc_6  ( .A(\u_div/AInv [6]), .B(\u_div/AIncCry [6]), 
        .CO(\u_div/AIncCry [7]), .S(\u_div/PartRem[7][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_0  ( .A(\u_div/PartRem[2][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[1][1] ), .S(\u_div/SumTmp[1][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_0  ( .A(\u_div/PartRem[3][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[2][1] ), .S(\u_div/SumTmp[2][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_0  ( .A(\u_div/PartRem[4][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[3][1] ), .S(\u_div/SumTmp[3][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_0  ( .A(\u_div/PartRem[5][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[4][1] ), .S(\u_div/SumTmp[4][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_0  ( .A(\u_div/PartRem[6][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[5][1] ), .S(\u_div/SumTmp[5][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_6_0  ( .A(\u_div/PartRem[7][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[6][1] ), .S(\u_div/SumTmp[6][0] ) );
  ADDHX1M \u_div/u_ha_QInc_0  ( .A(\u_div/QInv [0]), .B(\u_div/QIncCry [0]), 
        .CO(\u_div/QIncCry [1]), .S(quotient[0]) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_5  ( .A(\u_div/PartRem[1][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_0_6  ( .A(\u_div/PartRem[1][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] )
         );
  ADDHX1M \u_div/u_ha_QInc_1  ( .A(\u_div/QInv [1]), .B(\u_div/QIncCry [1]), 
        .CO(\u_div/QIncCry [2]), .S(quotient[1]) );
  ADDHX1M \u_div/u_ha_QInc_7  ( .A(\u_div/QInv [7]), .B(\u_div/QIncCry [7]), 
        .CO(\u_div/QIncCry [8]), .S(quotient[7]) );
  ADDHX1M \u_div/u_ha_QInc_6  ( .A(\u_div/QInv [6]), .B(\u_div/QIncCry [6]), 
        .CO(\u_div/QIncCry [7]), .S(quotient[6]) );
  ADDHX1M \u_div/u_ha_QInc_5  ( .A(\u_div/QInv [5]), .B(\u_div/QIncCry [5]), 
        .CO(\u_div/QIncCry [6]), .S(quotient[5]) );
  ADDHX1M \u_div/u_ha_QInc_4  ( .A(\u_div/QInv [4]), .B(\u_div/QIncCry [4]), 
        .CO(\u_div/QIncCry [5]), .S(quotient[4]) );
  ADDHX1M \u_div/u_ha_QInc_2  ( .A(\u_div/QInv [2]), .B(\u_div/QIncCry [2]), 
        .CO(\u_div/QIncCry [3]), .S(quotient[2]) );
  ADDHX1M \u_div/u_ha_QInc_3  ( .A(\u_div/QInv [3]), .B(\u_div/QIncCry [3]), 
        .CO(\u_div/QIncCry [4]), .S(quotient[3]) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_5  ( .A(\u_div/PartRem[4][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[3][5] ), .CO(\u_div/CryTmp[3][6] ), 
        .S(\u_div/SumTmp[3][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_4  ( .A(\u_div/PartRem[5][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[4][4] ), .CO(\u_div/CryTmp[4][5] ), 
        .S(\u_div/SumTmp[4][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_3  ( .A(\u_div/PartRem[6][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[5][3] ), .CO(\u_div/CryTmp[5][4] ), 
        .S(\u_div/SumTmp[5][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_6_2  ( .A(\u_div/PartRem[7][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[6][2] ), .CO(\u_div/CryTmp[6][3] ), 
        .S(\u_div/SumTmp[6][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_7_1  ( .A(n1), .B(n2), .CI(
        \u_div/CryTmp[7][1] ), .CO(\u_div/CryTmp[7][2] ), .S(
        \u_div/SumTmp[7][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_5  ( .A(\u_div/PartRem[2][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), 
        .S(\u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_3  ( .A(\u_div/PartRem[1][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_0_4  ( .A(\u_div/PartRem[1][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_1_4  ( .A(\u_div/PartRem[2][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), 
        .S(\u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_3  ( .A(\u_div/PartRem[2][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), 
        .S(\u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_0  ( .A(\u_div/PartRem[1][0] ), .B(n6), .CI(
        n7), .CO(\u_div/CryTmp[0][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n2), .CI(
        \u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_2  ( .A(\u_div/PartRem[1][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_2_5  ( .A(\u_div/PartRem[3][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), 
        .S(\u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_2  ( .A(\u_div/PartRem[2][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), 
        .S(\u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_4  ( .A(\u_div/PartRem[3][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), 
        .S(\u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n2), .CI(
        \u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_3  ( .A(\u_div/PartRem[3][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), 
        .S(\u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_2  ( .A(\u_div/PartRem[3][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), 
        .S(\u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n2), .CI(
        \u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_4  ( .A(\u_div/PartRem[4][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), 
        .S(\u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_3  ( .A(\u_div/PartRem[4][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), 
        .S(\u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_2  ( .A(\u_div/PartRem[4][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), 
        .S(\u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n2), .CI(
        \u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_3  ( .A(\u_div/PartRem[5][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), 
        .S(\u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_2  ( .A(\u_div/PartRem[5][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), 
        .S(\u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n2), .CI(
        \u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_2  ( .A(\u_div/PartRem[6][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), 
        .S(\u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n2), .CI(
        \u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n2), .CI(
        \u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_7_0  ( .A(\u_div/AIncCry [7]), .B(n6), .CI(n7), 
        .CO(\u_div/CryTmp[7][1] ), .S(\u_div/SumTmp[7][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_6  ( .A(\u_div/PartRem[2][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), 
        .S(\u_div/SumTmp[1][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_6  ( .A(\u_div/PartRem[3][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[2][6] ), .CO(\u_div/CryTmp[2][7] ), 
        .S(\u_div/SumTmp[2][6] ) );
  CLKXOR2X2M \u_div/u_ha_QInc_8  ( .A(\u_div/QInv [8]), .B(\u_div/QIncCry [8]), 
        .Y(quotient[8]) );
  AND2X2M U1 ( .A(n8), .B(\u_div/SumTmp[8][0] ), .Y(n1) );
  CLKXOR2X2M U2 ( .A(n7), .B(b[1]), .Y(n2) );
  INVX2M U3 ( .A(b[7]), .Y(n7) );
  BUFX2M U4 ( .A(\u_div/BInv [0]), .Y(n6) );
  OR2X2M U5 ( .A(\u_div/PartRem[2][7] ), .B(\u_div/CryTmp[1][7] ), .Y(
        \u_div/QAbs [1]) );
  MXI2X1M U6 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        \u_div/QAbs [1]), .Y(n3) );
  AND2X2M U7 ( .A(n7), .B(n6), .Y(n4) );
  XNOR2X2M U8 ( .A(n6), .B(b[7]), .Y(\u_div/SumTmp[8][0] ) );
  INVX2M U9 ( .A(\u_div/CryTmp[0][7] ), .Y(n5) );
  NAND2X2M U10 ( .A(n3), .B(n5), .Y(\u_div/QAbs [0]) );
  CLKXOR2X2M U11 ( .A(b[0]), .B(n7), .Y(\u_div/BInv [0]) );
  CLKXOR2X2M U12 ( .A(a[8]), .B(b[7]), .Y(n9) );
  CLKXOR2X2M U13 ( .A(n8), .B(n9), .Y(\u_div/QInv [8]) );
  CLKXOR2X2M U14 ( .A(n10), .B(n9), .Y(\u_div/QInv [7]) );
  CLKXOR2X2M U15 ( .A(n11), .B(n9), .Y(\u_div/QInv [6]) );
  CLKXOR2X2M U16 ( .A(n12), .B(n9), .Y(\u_div/QInv [5]) );
  CLKXOR2X2M U17 ( .A(n13), .B(n9), .Y(\u_div/QInv [4]) );
  CLKXOR2X2M U18 ( .A(n14), .B(n9), .Y(\u_div/QInv [3]) );
  CLKXOR2X2M U19 ( .A(\u_div/CryTmp[2][7] ), .B(n9), .Y(\u_div/QInv [2]) );
  CLKXOR2X2M U20 ( .A(\u_div/QAbs [1]), .B(n9), .Y(\u_div/QInv [1]) );
  CLKXOR2X2M U21 ( .A(\u_div/QAbs [0]), .B(n9), .Y(\u_div/QInv [0]) );
  AND2X1M U22 ( .A(n15), .B(n9), .Y(\u_div/QIncCry [0]) );
  CLKMX2X2M U23 ( .A(\u_div/PartRem[3][6] ), .B(\u_div/SumTmp[2][6] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][7] ) );
  CLKMX2X2M U24 ( .A(\u_div/PartRem[4][5] ), .B(\u_div/SumTmp[3][5] ), .S0(n14), .Y(\u_div/PartRem[3][6] ) );
  CLKMX2X2M U25 ( .A(\u_div/PartRem[5][4] ), .B(\u_div/SumTmp[4][4] ), .S0(n13), .Y(\u_div/PartRem[4][5] ) );
  CLKMX2X2M U26 ( .A(\u_div/PartRem[6][3] ), .B(\u_div/SumTmp[5][3] ), .S0(n12), .Y(\u_div/PartRem[5][4] ) );
  CLKMX2X2M U27 ( .A(\u_div/PartRem[7][2] ), .B(\u_div/SumTmp[6][2] ), .S0(n11), .Y(\u_div/PartRem[6][3] ) );
  CLKMX2X2M U28 ( .A(n1), .B(\u_div/SumTmp[7][1] ), .S0(n10), .Y(
        \u_div/PartRem[7][2] ) );
  AND3X1M U29 ( .A(n16), .B(n15), .C(n4), .Y(n8) );
  NAND3BX1M U30 ( .AN(b[0]), .B(n7), .C(n16), .Y(n15) );
  AND2X1M U31 ( .A(n17), .B(n2), .Y(n16) );
  CLKMX2X2M U32 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U33 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(n14), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U34 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(n13), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(n12), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(n11), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U37 ( .A(\u_div/AIncCry [7]), .B(\u_div/SumTmp[7][0] ), .S0(n10), 
        .Y(\u_div/PartRem[7][1] ) );
  AND2X1M U38 ( .A(\u_div/CryTmp[7][2] ), .B(n17), .Y(n10) );
  AND2X1M U39 ( .A(n18), .B(\u_div/BInv [2]), .Y(n17) );
  CLKMX2X2M U40 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(n14), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(n13), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(n12), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[7][0] ), .B(\u_div/SumTmp[6][0] ), .S0(n11), .Y(\u_div/PartRem[6][1] ) );
  AND2X1M U46 ( .A(\u_div/CryTmp[6][3] ), .B(n18), .Y(n11) );
  AND2X1M U47 ( .A(n19), .B(\u_div/BInv [3]), .Y(n18) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U49 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(n14), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U51 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(n13), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U52 ( .A(\u_div/PartRem[6][0] ), .B(\u_div/SumTmp[5][0] ), .S0(n12), .Y(\u_div/PartRem[5][1] ) );
  AND2X1M U53 ( .A(\u_div/CryTmp[5][4] ), .B(n19), .Y(n12) );
  AND2X1M U54 ( .A(n20), .B(\u_div/BInv [4]), .Y(n19) );
  CLKMX2X2M U55 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U56 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(n14), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U58 ( .A(\u_div/PartRem[5][0] ), .B(\u_div/SumTmp[4][0] ), .S0(n13), .Y(\u_div/PartRem[4][1] ) );
  AND2X1M U59 ( .A(\u_div/CryTmp[4][5] ), .B(n20), .Y(n13) );
  AND2X1M U60 ( .A(\u_div/BInv [6]), .B(\u_div/BInv [5]), .Y(n20) );
  CLKMX2X2M U61 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U62 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U63 ( .A(\u_div/PartRem[4][0] ), .B(\u_div/SumTmp[3][0] ), .S0(n14), .Y(\u_div/PartRem[3][1] ) );
  AND2X1M U64 ( .A(\u_div/CryTmp[3][6] ), .B(\u_div/BInv [6]), .Y(n14) );
  CLKMX2X2M U65 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U66 ( .A(\u_div/PartRem[3][0] ), .B(\u_div/SumTmp[2][0] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][1] ) );
  CLKMX2X2M U67 ( .A(\u_div/PartRem[2][0] ), .B(\u_div/SumTmp[1][0] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][1] ) );
  CLKXOR2X2M U68 ( .A(n7), .B(b[6]), .Y(\u_div/BInv [6]) );
  CLKXOR2X2M U69 ( .A(n7), .B(b[5]), .Y(\u_div/BInv [5]) );
  CLKXOR2X2M U70 ( .A(n7), .B(b[4]), .Y(\u_div/BInv [4]) );
  CLKXOR2X2M U71 ( .A(n7), .B(b[3]), .Y(\u_div/BInv [3]) );
  CLKXOR2X2M U72 ( .A(n7), .B(b[2]), .Y(\u_div/BInv [2]) );
  CLKXOR2X2M U73 ( .A(a[8]), .B(a[6]), .Y(\u_div/AInv [6]) );
  CLKXOR2X2M U74 ( .A(a[8]), .B(a[5]), .Y(\u_div/AInv [5]) );
  CLKXOR2X2M U75 ( .A(a[8]), .B(a[4]), .Y(\u_div/AInv [4]) );
  CLKXOR2X2M U76 ( .A(a[8]), .B(a[3]), .Y(\u_div/AInv [3]) );
  CLKXOR2X2M U77 ( .A(a[8]), .B(a[2]), .Y(\u_div/AInv [2]) );
  CLKXOR2X2M U78 ( .A(a[8]), .B(a[1]), .Y(\u_div/AInv [1]) );
  CLKXOR2X2M U79 ( .A(a[8]), .B(a[0]), .Y(\u_div/AInv [0]) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_sub_0 ( A, B, CI, 
        DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  XOR3XLM U2_8 ( .A(A[8]), .B(n2), .C(carry[8]), .Y(DIFF[8]) );
  INVX2M U1 ( .A(B[0]), .Y(n9) );
  INVX2M U2 ( .A(B[2]), .Y(n7) );
  INVX2M U3 ( .A(B[3]), .Y(n6) );
  INVX2M U4 ( .A(B[4]), .Y(n5) );
  INVX2M U5 ( .A(B[5]), .Y(n4) );
  INVX2M U6 ( .A(B[6]), .Y(n3) );
  INVX2M U7 ( .A(B[1]), .Y(n8) );
  NAND2X2M U8 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U9 ( .A(A[0]), .Y(n1) );
  INVX2M U10 ( .A(B[8]), .Y(n2) );
  XNOR2X2M U11 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_add_0 ( A, B, CI, 
        SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1, n2;
  wire   [8:1] carry;

  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(carry[8]), .S(SUM[7])
         );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  XOR3XLM U1_8 ( .A(A[8]), .B(B[8]), .C(carry[8]), .Y(SUM[8]) );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  XNOR2X2M U2 ( .A(B[0]), .B(n2), .Y(SUM[0]) );
  INVX2M U3 ( .A(A[0]), .Y(n2) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_add_1 ( A, B, CI, 
        SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29;

  INVX2M U2 ( .A(A[6]), .Y(n7) );
  INVX2M U3 ( .A(B[6]), .Y(n8) );
  BUFX2M U4 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U5 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U6 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U7 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U8 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U9 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U10 ( .A(n9), .B(n10), .Y(SUM[9]) );
  NOR2X1M U11 ( .A(n11), .B(n12), .Y(n10) );
  CLKXOR2X2M U12 ( .A(n13), .B(n14), .Y(SUM[8]) );
  NAND2BX1M U13 ( .AN(n15), .B(n16), .Y(n13) );
  XOR3XLM U14 ( .A(B[7]), .B(A[7]), .C(n17), .Y(SUM[7]) );
  AOI21X1M U15 ( .A0(n8), .A1(n7), .B0(n17), .Y(SUM[6]) );
  XOR3XLM U16 ( .A(B[13]), .B(A[13]), .C(n18), .Y(SUM[13]) );
  OAI2BB1X1M U17 ( .A0N(n19), .A1N(A[12]), .B0(n20), .Y(n18) );
  OAI21X1M U18 ( .A0(A[12]), .A1(n19), .B0(B[12]), .Y(n20) );
  XOR3XLM U19 ( .A(B[12]), .B(A[12]), .C(n19), .Y(SUM[12]) );
  OAI21BX1M U20 ( .A0(n21), .A1(n22), .B0N(n23), .Y(n19) );
  XNOR2X1M U21 ( .A(n22), .B(n24), .Y(SUM[11]) );
  NOR2X1M U22 ( .A(n23), .B(n21), .Y(n24) );
  NOR2X1M U23 ( .A(B[11]), .B(A[11]), .Y(n21) );
  AND2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n23) );
  OA21X1M U25 ( .A0(n25), .A1(n26), .B0(n27), .Y(n22) );
  CLKXOR2X2M U26 ( .A(n28), .B(n26), .Y(SUM[10]) );
  AOI2BB1X1M U27 ( .A0N(n9), .A1N(n12), .B0(n11), .Y(n26) );
  AND2X1M U28 ( .A(B[9]), .B(A[9]), .Y(n11) );
  NOR2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n12) );
  OA21X1M U30 ( .A0(n14), .A1(n15), .B0(n16), .Y(n9) );
  CLKNAND2X2M U31 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NOR2X1M U32 ( .A(B[8]), .B(A[8]), .Y(n15) );
  AOI21BX1M U33 ( .A0(n17), .A1(A[7]), .B0N(n29), .Y(n14) );
  OAI21X1M U34 ( .A0(n17), .A1(A[7]), .B0(B[7]), .Y(n29) );
  NOR2X1M U35 ( .A(n8), .B(n7), .Y(n17) );
  NAND2BX1M U36 ( .AN(n25), .B(n27), .Y(n28) );
  CLKNAND2X2M U37 ( .A(B[10]), .B(A[10]), .Y(n27) );
  NOR2X1M U38 ( .A(B[10]), .B(A[10]), .Y(n25) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW02_mult_0 ( A, B, TC, 
        PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][7] , \CARRYB[7][6] ,
         \CARRYB[7][5] , \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] ,
         \CARRYB[7][1] , \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] ,
         \CARRYB[6][4] , \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] ,
         \CARRYB[6][0] , \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] ,
         \CARRYB[5][3] , \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] ,
         \CARRYB[4][6] , \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] ,
         \CARRYB[4][2] , \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] ,
         \CARRYB[3][5] , \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] ,
         \CARRYB[3][1] , \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] ,
         \CARRYB[2][4] , \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] ,
         \CARRYB[2][0] , \SUMB[7][7] , \SUMB[7][6] , \SUMB[7][5] ,
         \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] , \SUMB[7][1] , \SUMB[7][0] ,
         \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] , \SUMB[6][3] , \SUMB[6][2] ,
         \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] , \SUMB[5][4] , \SUMB[5][3] ,
         \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] , \SUMB[4][5] , \SUMB[4][4] ,
         \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] , \SUMB[3][6] , \SUMB[3][5] ,
         \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] , \SUMB[3][1] , \SUMB[2][6] ,
         \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] , \SUMB[2][2] , \SUMB[2][1] ,
         \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] , \SUMB[1][3] , \SUMB[1][2] ,
         \SUMB[1][1] , ZA, ZB, \A1[13] , \A1[12] , \A1[11] , \A1[10] , \A1[9] ,
         \A1[8] , \A1[7] , \A1[6] , \A1[5] , \A1[4] , \A1[3] , \A1[2] ,
         \A1[1] , \A1[0] , \A2[6] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40;
  assign ZA = A[7];
  assign ZB = B[7];

  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S14_7_0 ( .A(ZA), .B(ZB), .CI(\SUMB[7][0] ), .CO(\A2[6] ), .S(
        \A1[5] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n8), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S14_7 ( .A(n33), .B(n25), .CI(\ab[7][7] ), .CO(\CARRYB[7][7] ), .S(
        \SUMB[7][7] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n7), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n6), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n3), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n9), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  AND2X2M U2 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\SUMB[7][7] ), .Y(n10) );
  INVX2M U10 ( .A(\ab[0][5] ), .Y(n22) );
  INVX2M U11 ( .A(\ab[0][4] ), .Y(n21) );
  INVX2M U12 ( .A(\ab[0][2] ), .Y(n19) );
  INVX2M U13 ( .A(\ab[0][6] ), .Y(n23) );
  INVX2M U14 ( .A(\ab[0][3] ), .Y(n20) );
  XNOR2X2M U15 ( .A(\ab[1][0] ), .B(n18), .Y(PRODUCT[1]) );
  INVX2M U16 ( .A(\ab[0][1] ), .Y(n18) );
  CLKXOR2X2M U17 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U18 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  INVX2M U19 ( .A(\ab[0][7] ), .Y(n24) );
  XNOR2X2M U20 ( .A(\ab[1][6] ), .B(n24), .Y(\SUMB[1][6] ) );
  XNOR2X2M U21 ( .A(\ab[1][5] ), .B(n23), .Y(\SUMB[1][5] ) );
  XNOR2X2M U22 ( .A(\ab[1][4] ), .B(n22), .Y(\SUMB[1][4] ) );
  XNOR2X2M U23 ( .A(\ab[1][3] ), .B(n21), .Y(\SUMB[1][3] ) );
  XNOR2X2M U24 ( .A(\ab[1][1] ), .B(n19), .Y(\SUMB[1][1] ) );
  XNOR2X2M U25 ( .A(\ab[1][2] ), .B(n20), .Y(\SUMB[1][2] ) );
  XNOR2X2M U26 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U27 ( .A(\SUMB[7][1] ), .Y(n17) );
  AND2X2M U28 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  AND2X2M U29 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U30 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U31 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  CLKXOR2X2M U32 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  AND2X2M U33 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n13) );
  AND2X2M U34 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n14) );
  AND2X2M U35 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  CLKXOR2X2M U36 ( .A(\CARRYB[7][6] ), .B(\SUMB[7][7] ), .Y(\A1[12] ) );
  AND2X2M U37 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  INVX2M U38 ( .A(ZB), .Y(n25) );
  INVX2M U39 ( .A(A[0]), .Y(n40) );
  INVX2M U40 ( .A(A[1]), .Y(n39) );
  INVX2M U41 ( .A(B[0]), .Y(n32) );
  INVX2M U42 ( .A(A[2]), .Y(n38) );
  INVX2M U43 ( .A(B[6]), .Y(n26) );
  INVX2M U44 ( .A(B[2]), .Y(n30) );
  INVX2M U45 ( .A(B[3]), .Y(n29) );
  INVX2M U46 ( .A(B[1]), .Y(n31) );
  INVX2M U47 ( .A(B[4]), .Y(n28) );
  INVX2M U48 ( .A(B[5]), .Y(n27) );
  INVX2M U49 ( .A(A[6]), .Y(n34) );
  INVX2M U50 ( .A(A[3]), .Y(n37) );
  INVX2M U51 ( .A(A[4]), .Y(n36) );
  INVX2M U52 ( .A(A[5]), .Y(n35) );
  INVX2M U53 ( .A(ZA), .Y(n33) );
  NOR2X1M U54 ( .A(n25), .B(n33), .Y(\ab[7][7] ) );
  NOR2X1M U55 ( .A(B[6]), .B(n33), .Y(\ab[7][6] ) );
  NOR2X1M U56 ( .A(B[5]), .B(n33), .Y(\ab[7][5] ) );
  NOR2X1M U57 ( .A(B[4]), .B(n33), .Y(\ab[7][4] ) );
  NOR2X1M U58 ( .A(B[3]), .B(n33), .Y(\ab[7][3] ) );
  NOR2X1M U59 ( .A(B[2]), .B(n33), .Y(\ab[7][2] ) );
  NOR2X1M U60 ( .A(B[1]), .B(n33), .Y(\ab[7][1] ) );
  NOR2X1M U61 ( .A(B[0]), .B(n33), .Y(\ab[7][0] ) );
  NOR2X1M U62 ( .A(A[6]), .B(n25), .Y(\ab[6][7] ) );
  NOR2X1M U63 ( .A(n34), .B(n26), .Y(\ab[6][6] ) );
  NOR2X1M U64 ( .A(n34), .B(n27), .Y(\ab[6][5] ) );
  NOR2X1M U65 ( .A(n34), .B(n28), .Y(\ab[6][4] ) );
  NOR2X1M U66 ( .A(n34), .B(n29), .Y(\ab[6][3] ) );
  NOR2X1M U67 ( .A(n34), .B(n30), .Y(\ab[6][2] ) );
  NOR2X1M U68 ( .A(n34), .B(n31), .Y(\ab[6][1] ) );
  NOR2X1M U69 ( .A(n34), .B(n32), .Y(\ab[6][0] ) );
  NOR2X1M U70 ( .A(A[5]), .B(n25), .Y(\ab[5][7] ) );
  NOR2X1M U71 ( .A(n26), .B(n35), .Y(\ab[5][6] ) );
  NOR2X1M U72 ( .A(n27), .B(n35), .Y(\ab[5][5] ) );
  NOR2X1M U73 ( .A(n28), .B(n35), .Y(\ab[5][4] ) );
  NOR2X1M U74 ( .A(n29), .B(n35), .Y(\ab[5][3] ) );
  NOR2X1M U75 ( .A(n30), .B(n35), .Y(\ab[5][2] ) );
  NOR2X1M U76 ( .A(n31), .B(n35), .Y(\ab[5][1] ) );
  NOR2X1M U77 ( .A(n32), .B(n35), .Y(\ab[5][0] ) );
  NOR2X1M U78 ( .A(A[4]), .B(n25), .Y(\ab[4][7] ) );
  NOR2X1M U79 ( .A(n26), .B(n36), .Y(\ab[4][6] ) );
  NOR2X1M U80 ( .A(n27), .B(n36), .Y(\ab[4][5] ) );
  NOR2X1M U81 ( .A(n28), .B(n36), .Y(\ab[4][4] ) );
  NOR2X1M U82 ( .A(n29), .B(n36), .Y(\ab[4][3] ) );
  NOR2X1M U83 ( .A(n30), .B(n36), .Y(\ab[4][2] ) );
  NOR2X1M U84 ( .A(n31), .B(n36), .Y(\ab[4][1] ) );
  NOR2X1M U85 ( .A(n32), .B(n36), .Y(\ab[4][0] ) );
  NOR2X1M U86 ( .A(A[3]), .B(n25), .Y(\ab[3][7] ) );
  NOR2X1M U87 ( .A(n26), .B(n37), .Y(\ab[3][6] ) );
  NOR2X1M U88 ( .A(n27), .B(n37), .Y(\ab[3][5] ) );
  NOR2X1M U89 ( .A(n28), .B(n37), .Y(\ab[3][4] ) );
  NOR2X1M U90 ( .A(n29), .B(n37), .Y(\ab[3][3] ) );
  NOR2X1M U91 ( .A(n30), .B(n37), .Y(\ab[3][2] ) );
  NOR2X1M U92 ( .A(n31), .B(n37), .Y(\ab[3][1] ) );
  NOR2X1M U93 ( .A(n32), .B(n37), .Y(\ab[3][0] ) );
  NOR2X1M U94 ( .A(A[2]), .B(n25), .Y(\ab[2][7] ) );
  NOR2X1M U95 ( .A(n26), .B(n38), .Y(\ab[2][6] ) );
  NOR2X1M U96 ( .A(n27), .B(n38), .Y(\ab[2][5] ) );
  NOR2X1M U97 ( .A(n28), .B(n38), .Y(\ab[2][4] ) );
  NOR2X1M U98 ( .A(n29), .B(n38), .Y(\ab[2][3] ) );
  NOR2X1M U99 ( .A(n30), .B(n38), .Y(\ab[2][2] ) );
  NOR2X1M U100 ( .A(n31), .B(n38), .Y(\ab[2][1] ) );
  NOR2X1M U101 ( .A(n32), .B(n38), .Y(\ab[2][0] ) );
  NOR2X1M U102 ( .A(A[1]), .B(n25), .Y(\ab[1][7] ) );
  NOR2X1M U103 ( .A(n26), .B(n39), .Y(\ab[1][6] ) );
  NOR2X1M U104 ( .A(n27), .B(n39), .Y(\ab[1][5] ) );
  NOR2X1M U105 ( .A(n28), .B(n39), .Y(\ab[1][4] ) );
  NOR2X1M U106 ( .A(n29), .B(n39), .Y(\ab[1][3] ) );
  NOR2X1M U107 ( .A(n30), .B(n39), .Y(\ab[1][2] ) );
  NOR2X1M U108 ( .A(n31), .B(n39), .Y(\ab[1][1] ) );
  NOR2X1M U109 ( .A(n32), .B(n39), .Y(\ab[1][0] ) );
  NOR2X1M U110 ( .A(A[0]), .B(n25), .Y(\ab[0][7] ) );
  NOR2X1M U111 ( .A(n26), .B(n40), .Y(\ab[0][6] ) );
  NOR2X1M U112 ( .A(n27), .B(n40), .Y(\ab[0][5] ) );
  NOR2X1M U113 ( .A(n28), .B(n40), .Y(\ab[0][4] ) );
  NOR2X1M U114 ( .A(n29), .B(n40), .Y(\ab[0][3] ) );
  NOR2X1M U115 ( .A(n30), .B(n40), .Y(\ab[0][2] ) );
  NOR2X1M U116 ( .A(n31), .B(n40), .Y(\ab[0][1] ) );
  NOR2X1M U117 ( .A(n32), .B(n40), .Y(PRODUCT[0]) );
  CLKINVX1M U119 ( .A(\CARRYB[7][7] ), .Y(\A1[13] ) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_add_1 FS_1 ( .A({
        \A1[13] , \A1[12] , \A1[11] , \A1[10] , \A1[9] , \A1[8] , \A1[7] , 
        \A1[6] , \A1[5] , \A1[4] , \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({
        n10, n16, n15, n13, n14, n11, n12, \A2[6] , 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0}), .CI(1'b0), .SUM(PRODUCT[15:2]) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_test_1 ( A, B, ALU_FUN, 
        Arith_Enable, CLK, RST, Arith_OUT, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [15:0] Arith_OUT;
  input Arith_Enable, CLK, RST, test_si, test_se;
  wire   N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31,
         N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59,
         N60, N77, N78, N79, N80, N81, N82, N83, N84, N85, N86, N87, N88, N89,
         N90, N91, N92, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n3, n4, n5;

  SDFFRQX2M \Arith_OUT_reg[15]  ( .D(N92), .SI(Arith_OUT[14]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[15]) );
  SDFFRQX2M \Arith_OUT_reg[14]  ( .D(N91), .SI(Arith_OUT[13]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[14]) );
  SDFFRQX2M \Arith_OUT_reg[13]  ( .D(N90), .SI(Arith_OUT[12]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[13]) );
  SDFFRQX2M \Arith_OUT_reg[12]  ( .D(N89), .SI(Arith_OUT[11]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[12]) );
  SDFFRQX2M \Arith_OUT_reg[11]  ( .D(N88), .SI(Arith_OUT[10]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[11]) );
  SDFFRQX2M \Arith_OUT_reg[10]  ( .D(N87), .SI(Arith_OUT[9]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[10]) );
  SDFFRQX2M \Arith_OUT_reg[9]  ( .D(N86), .SI(Arith_OUT[8]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[9]) );
  SDFFRQX2M \Arith_OUT_reg[8]  ( .D(N85), .SI(Arith_OUT[7]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[8]) );
  SDFFRQX2M \Arith_OUT_reg[7]  ( .D(N84), .SI(Arith_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[7]) );
  SDFFRQX2M \Arith_OUT_reg[6]  ( .D(N83), .SI(Arith_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[6]) );
  SDFFRQX2M \Arith_OUT_reg[5]  ( .D(N82), .SI(Arith_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[5]) );
  SDFFRQX2M \Arith_OUT_reg[4]  ( .D(N81), .SI(Arith_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[4]) );
  SDFFRQX2M \Arith_OUT_reg[3]  ( .D(N80), .SI(Arith_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[3]) );
  SDFFRQX2M \Arith_OUT_reg[2]  ( .D(N79), .SI(Arith_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[2]) );
  SDFFRQX2M \Arith_OUT_reg[1]  ( .D(N78), .SI(Arith_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[1]) );
  SDFFRQX2M \Arith_OUT_reg[0]  ( .D(N77), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Arith_OUT[0]) );
  OAI2BB2X1M U21 ( .B0(n34), .B1(n4), .A0N(N39), .A1N(n3), .Y(N80) );
  AOI222X1M U22 ( .A0(N21), .A1(n27), .B0(N55), .B1(n28), .C0(N30), .C1(n29), 
        .Y(n34) );
  OAI2BB2X1M U23 ( .B0(n33), .B1(n4), .A0N(N40), .A1N(n3), .Y(N81) );
  AOI222X1M U24 ( .A0(N22), .A1(n27), .B0(N56), .B1(n28), .C0(N31), .C1(n29), 
        .Y(n33) );
  OAI2BB2X1M U25 ( .B0(n32), .B1(n4), .A0N(N41), .A1N(n3), .Y(N82) );
  AOI222X1M U26 ( .A0(N23), .A1(n27), .B0(N57), .B1(n28), .C0(N32), .C1(n29), 
        .Y(n32) );
  OAI2BB2X1M U27 ( .B0(n31), .B1(n4), .A0N(N42), .A1N(n3), .Y(N83) );
  AOI222X1M U28 ( .A0(N24), .A1(n27), .B0(N58), .B1(n28), .C0(N33), .C1(n29), 
        .Y(n31) );
  OAI2BB2X1M U29 ( .B0(n30), .B1(n4), .A0N(N43), .A1N(n3), .Y(N84) );
  AOI222X1M U30 ( .A0(N25), .A1(n27), .B0(N59), .B1(n28), .C0(N34), .C1(n29), 
        .Y(n30) );
  OAI2BB1X2M U31 ( .A0N(N44), .A1N(n3), .B0(n25), .Y(N85) );
  OAI2BB1X2M U32 ( .A0N(N45), .A1N(n3), .B0(n25), .Y(N86) );
  OAI2BB1X2M U33 ( .A0N(N46), .A1N(n3), .B0(n25), .Y(N87) );
  OAI2BB1X2M U34 ( .A0N(N47), .A1N(n3), .B0(n25), .Y(N88) );
  OAI2BB1X2M U35 ( .A0N(N48), .A1N(n3), .B0(n25), .Y(N89) );
  OAI2BB1X2M U36 ( .A0N(N49), .A1N(n3), .B0(n25), .Y(N90) );
  OAI2BB1X2M U37 ( .A0N(N50), .A1N(n3), .B0(n25), .Y(N91) );
  OAI2BB1X2M U38 ( .A0N(N51), .A1N(n3), .B0(n25), .Y(N92) );
  OAI2BB2X1M U39 ( .B0(n36), .B1(n4), .A0N(N37), .A1N(n3), .Y(N78) );
  AOI222X1M U40 ( .A0(N19), .A1(n27), .B0(N53), .B1(n28), .C0(N28), .C1(n29), 
        .Y(n36) );
  OAI2BB2X1M U41 ( .B0(n35), .B1(n4), .A0N(N38), .A1N(n3), .Y(N79) );
  AOI222X1M U42 ( .A0(N20), .A1(n27), .B0(N54), .B1(n28), .C0(N29), .C1(n29), 
        .Y(n35) );
  INVX2M U43 ( .A(Arith_Enable), .Y(n4) );
  NAND2BX2M U44 ( .AN(n26), .B(Arith_Enable), .Y(n25) );
  AOI222X1M U45 ( .A0(N26), .A1(n27), .B0(N60), .B1(n28), .C0(N35), .C1(n29), 
        .Y(n26) );
  OAI2BB2X1M U46 ( .B0(n37), .B1(n4), .A0N(N36), .A1N(n3), .Y(N77) );
  AOI222X1M U47 ( .A0(N18), .A1(n27), .B0(N52), .B1(n28), .C0(N27), .C1(n29), 
        .Y(n37) );
  INVX2M U48 ( .A(ALU_FUN[1]), .Y(n5) );
  AND2X2M U49 ( .A(ALU_FUN[0]), .B(n5), .Y(n29) );
  BUFX2M U50 ( .A(n24), .Y(n3) );
  NOR3X2M U51 ( .A(n5), .B(ALU_FUN[0]), .C(n4), .Y(n24) );
  NOR2X2M U52 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n27) );
  AND2X2M U53 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n28) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW_div_tc_0 div_34 ( .a({
        A[7], A}), .b(B), .quotient({N60, N59, N58, N57, N56, N55, N54, N53, 
        N52}) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_sub_0 sub_28 ( .A({A[7], 
        A}), .B({B[7], B}), .CI(1'b0), .DIFF({N35, N34, N33, N32, N31, N30, 
        N29, N28, N27}) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_add_0 add_25 ( .A({A[7], 
        A}), .B({B[7], B}), .CI(1'b0), .SUM({N26, N25, N24, N23, N22, N21, N20, 
        N19, N18}) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW02_mult_0 mult_31 ( .A(A), 
        .B(B), .TC(1'b1), .PRODUCT({N51, N50, N49, N48, N47, N46, N45, N44, 
        N43, N42, N41, N40, N39, N38, N37, N36}) );
endmodule


module LOGIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8_test_1 ( A, B, ALU_FUN, 
        Logic_Enable, CLK, RST, Logic_OUT, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Logic_OUT;
  input Logic_Enable, CLK, RST, test_si, test_se;
  wire   N56, N57, N58, N59, N60, N61, N62, N63, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n52;

  SDFFRQX2M \Logic_OUT_reg[1]  ( .D(N57), .SI(Logic_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[1]) );
  SDFFRQX2M \Logic_OUT_reg[0]  ( .D(N56), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Logic_OUT[0]) );
  SDFFRQX2M \Logic_OUT_reg[7]  ( .D(N63), .SI(Logic_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[7]) );
  SDFFRQX2M \Logic_OUT_reg[6]  ( .D(N62), .SI(Logic_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[6]) );
  SDFFRQX2M \Logic_OUT_reg[5]  ( .D(N61), .SI(Logic_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[5]) );
  SDFFRQX2M \Logic_OUT_reg[4]  ( .D(N60), .SI(Logic_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[4]) );
  SDFFRQX2M \Logic_OUT_reg[3]  ( .D(N59), .SI(Logic_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[3]) );
  SDFFRQX2M \Logic_OUT_reg[2]  ( .D(N58), .SI(Logic_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[2]) );
  NAND2X2M U11 ( .A(Logic_Enable), .B(n10), .Y(n32) );
  OAI21X2M U12 ( .A0(n32), .A1(n52), .B0(n28), .Y(n51) );
  OAI21X2M U13 ( .A0(n32), .A1(n23), .B0(n28), .Y(n48) );
  OAI21X2M U14 ( .A0(n32), .A1(n22), .B0(n28), .Y(n45) );
  OAI21X2M U15 ( .A0(n32), .A1(n21), .B0(n28), .Y(n42) );
  OAI21X2M U16 ( .A0(n32), .A1(n20), .B0(n28), .Y(n39) );
  OAI21X2M U17 ( .A0(n32), .A1(n19), .B0(n28), .Y(n36) );
  OAI21X2M U18 ( .A0(n32), .A1(n18), .B0(n28), .Y(n31) );
  NAND3X2M U19 ( .A(ALU_FUN[0]), .B(n10), .C(Logic_Enable), .Y(n28) );
  OAI221X1M U20 ( .A0(A[6]), .A1(n9), .B0(n18), .B1(n28), .C0(n29), .Y(N62) );
  AOI22X1M U21 ( .A0(n30), .A1(n11), .B0(B[6]), .B1(n31), .Y(n29) );
  INVX2M U22 ( .A(B[6]), .Y(n11) );
  OAI21X2M U23 ( .A0(A[6]), .A1(n33), .B0(n9), .Y(n30) );
  OAI221X1M U24 ( .A0(A[0]), .A1(n9), .B0(n28), .B1(n52), .C0(n49), .Y(N56) );
  AOI22X1M U25 ( .A0(n50), .A1(n17), .B0(B[0]), .B1(n51), .Y(n49) );
  INVX2M U26 ( .A(B[0]), .Y(n17) );
  OAI21X2M U27 ( .A0(A[0]), .A1(n33), .B0(n9), .Y(n50) );
  OAI221X1M U28 ( .A0(A[1]), .A1(n9), .B0(n28), .B1(n23), .C0(n46), .Y(N57) );
  AOI22X1M U29 ( .A0(n47), .A1(n16), .B0(B[1]), .B1(n48), .Y(n46) );
  INVX2M U30 ( .A(B[1]), .Y(n16) );
  OAI21X2M U31 ( .A0(A[1]), .A1(n33), .B0(n9), .Y(n47) );
  OAI221X1M U32 ( .A0(A[2]), .A1(n9), .B0(n28), .B1(n22), .C0(n43), .Y(N58) );
  AOI22X1M U33 ( .A0(n44), .A1(n15), .B0(B[2]), .B1(n45), .Y(n43) );
  INVX2M U34 ( .A(B[2]), .Y(n15) );
  OAI21X2M U35 ( .A0(A[2]), .A1(n33), .B0(n9), .Y(n44) );
  OAI221X1M U36 ( .A0(A[3]), .A1(n9), .B0(n28), .B1(n21), .C0(n40), .Y(N59) );
  AOI22X1M U37 ( .A0(n41), .A1(n14), .B0(B[3]), .B1(n42), .Y(n40) );
  INVX2M U38 ( .A(B[3]), .Y(n14) );
  OAI21X2M U39 ( .A0(A[3]), .A1(n33), .B0(n9), .Y(n41) );
  OAI221X1M U40 ( .A0(A[4]), .A1(n9), .B0(n28), .B1(n20), .C0(n37), .Y(N60) );
  AOI22X1M U41 ( .A0(n38), .A1(n13), .B0(B[4]), .B1(n39), .Y(n37) );
  INVX2M U42 ( .A(B[4]), .Y(n13) );
  OAI21X2M U43 ( .A0(A[4]), .A1(n33), .B0(n9), .Y(n38) );
  OAI221X1M U44 ( .A0(A[5]), .A1(n9), .B0(n28), .B1(n19), .C0(n34), .Y(N61) );
  AOI22X1M U45 ( .A0(n35), .A1(n12), .B0(B[5]), .B1(n36), .Y(n34) );
  INVX2M U46 ( .A(B[5]), .Y(n12) );
  OAI21X2M U47 ( .A0(A[5]), .A1(n33), .B0(n9), .Y(n35) );
  NAND2X2M U48 ( .A(Logic_Enable), .B(ALU_FUN[1]), .Y(n33) );
  INVX2M U49 ( .A(ALU_FUN[1]), .Y(n10) );
  INVX2M U50 ( .A(A[6]), .Y(n18) );
  BUFX2M U51 ( .A(n27), .Y(n9) );
  NAND3BX2M U52 ( .AN(ALU_FUN[0]), .B(ALU_FUN[1]), .C(Logic_Enable), .Y(n27)
         );
  INVX2M U53 ( .A(A[0]), .Y(n52) );
  INVX2M U54 ( .A(A[1]), .Y(n23) );
  INVX2M U55 ( .A(A[2]), .Y(n22) );
  INVX2M U56 ( .A(A[3]), .Y(n21) );
  INVX2M U57 ( .A(A[4]), .Y(n20) );
  INVX2M U58 ( .A(A[5]), .Y(n19) );
  NOR2BX2M U59 ( .AN(Logic_Enable), .B(n24), .Y(N63) );
  XNOR2X2M U60 ( .A(ALU_FUN[1]), .B(n25), .Y(n24) );
  OAI2BB1X2M U61 ( .A0N(ALU_FUN[0]), .A1N(A[7]), .B0(n26), .Y(n25) );
  OAI21X2M U62 ( .A0(ALU_FUN[0]), .A1(A[7]), .B0(B[7]), .Y(n26) );
endmodule


module SHIFT_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8_test_1 ( A, B, ALU_FUN, 
        Shift_Enable, CLK, RST, Shift_OUT, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Shift_OUT;
  input Shift_Enable, CLK, RST, test_si, test_se;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n9, n10,
         n11;

  SDFFRQX2M \Shift_OUT_reg[7]  ( .D(N31), .SI(Shift_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[7]) );
  SDFFRQX2M \Shift_OUT_reg[6]  ( .D(N30), .SI(Shift_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[6]) );
  SDFFRQX2M \Shift_OUT_reg[5]  ( .D(N29), .SI(Shift_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[5]) );
  SDFFRQX2M \Shift_OUT_reg[4]  ( .D(N28), .SI(Shift_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[4]) );
  SDFFRQX2M \Shift_OUT_reg[3]  ( .D(N27), .SI(Shift_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[3]) );
  SDFFRQX2M \Shift_OUT_reg[2]  ( .D(N26), .SI(Shift_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[2]) );
  SDFFRQX2M \Shift_OUT_reg[1]  ( .D(N25), .SI(Shift_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[1]) );
  SDFFRQX2M \Shift_OUT_reg[0]  ( .D(N24), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Shift_OUT[0]) );
  INVX2M U11 ( .A(Shift_Enable), .Y(n9) );
  NOR2X2M U12 ( .A(n10), .B(n11), .Y(n13) );
  NOR2X2M U13 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n18) );
  NOR2X2M U14 ( .A(n10), .B(ALU_FUN[0]), .Y(n17) );
  NOR2X2M U15 ( .A(n11), .B(ALU_FUN[1]), .Y(n14) );
  INVX2M U16 ( .A(ALU_FUN[1]), .Y(n10) );
  INVX2M U17 ( .A(ALU_FUN[0]), .Y(n11) );
  AOI21X2M U18 ( .A0(n15), .A1(n16), .B0(n9), .Y(N30) );
  AOI22X1M U19 ( .A0(A[5]), .A1(n14), .B0(A[7]), .B1(n18), .Y(n15) );
  AOI22X1M U20 ( .A0(B[5]), .A1(n13), .B0(B[7]), .B1(n17), .Y(n16) );
  AOI21X2M U21 ( .A0(n27), .A1(n28), .B0(n9), .Y(N25) );
  AOI22X1M U22 ( .A0(A[0]), .A1(n14), .B0(A[2]), .B1(n18), .Y(n27) );
  AOI22X1M U23 ( .A0(B[0]), .A1(n13), .B0(B[2]), .B1(n17), .Y(n28) );
  AOI21X2M U24 ( .A0(n25), .A1(n26), .B0(n9), .Y(N26) );
  AOI22X1M U25 ( .A0(A[1]), .A1(n14), .B0(A[3]), .B1(n18), .Y(n25) );
  AOI22X1M U26 ( .A0(B[1]), .A1(n13), .B0(B[3]), .B1(n17), .Y(n26) );
  AOI21X2M U27 ( .A0(n23), .A1(n24), .B0(n9), .Y(N27) );
  AOI22X1M U28 ( .A0(A[2]), .A1(n14), .B0(A[4]), .B1(n18), .Y(n23) );
  AOI22X1M U29 ( .A0(B[2]), .A1(n13), .B0(B[4]), .B1(n17), .Y(n24) );
  AOI21X2M U30 ( .A0(n21), .A1(n22), .B0(n9), .Y(N28) );
  AOI22X1M U31 ( .A0(A[3]), .A1(n14), .B0(n18), .B1(A[5]), .Y(n21) );
  AOI22X1M U32 ( .A0(B[3]), .A1(n13), .B0(n17), .B1(B[5]), .Y(n22) );
  AOI21X2M U33 ( .A0(n19), .A1(n20), .B0(n9), .Y(N29) );
  AOI22X1M U34 ( .A0(A[4]), .A1(n14), .B0(n18), .B1(A[6]), .Y(n19) );
  AOI22X1M U35 ( .A0(B[4]), .A1(n13), .B0(n17), .B1(B[6]), .Y(n20) );
  NOR2X2M U36 ( .A(n12), .B(n9), .Y(N31) );
  AOI22X1M U37 ( .A0(B[6]), .A1(n13), .B0(A[6]), .B1(n14), .Y(n12) );
  NOR2X2M U38 ( .A(n29), .B(n9), .Y(N24) );
  AOI22X1M U39 ( .A0(B[1]), .A1(n17), .B0(A[1]), .B1(n18), .Y(n29) );
endmodule


module CMP_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH2_test_1 ( A, B, ALU_FUN, 
        CMP_Enable, CLK, RST, CMP_OUT, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [1:0] CMP_OUT;
  input CMP_Enable, CLK, RST, test_si, test_se;
  wire   N18, N19, N20, N23, N24, n10, n11, n1, n2, n3, n4, n7, n8, n9, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42;

  SDFFRQX2M \CMP_OUT_reg[1]  ( .D(N24), .SI(CMP_OUT[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(CMP_OUT[1]) );
  SDFFRQX2M \CMP_OUT_reg[0]  ( .D(N23), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(CMP_OUT[0]) );
  INVX2M U5 ( .A(CMP_Enable), .Y(n40) );
  INVX2M U6 ( .A(B[6]), .Y(n39) );
  INVX2M U7 ( .A(A[6]), .Y(n32) );
  INVX2M U8 ( .A(n1), .Y(n35) );
  NOR3X2M U9 ( .A(n40), .B(n10), .C(n41), .Y(N24) );
  AOI22X1M U10 ( .A0(N19), .A1(n42), .B0(N20), .B1(ALU_FUN[0]), .Y(n10) );
  NOR3X2M U11 ( .A(n40), .B(n11), .C(n42), .Y(N23) );
  AOI22X1M U12 ( .A0(N18), .A1(n41), .B0(ALU_FUN[1]), .B1(N20), .Y(n11) );
  INVX2M U13 ( .A(n16), .Y(n37) );
  INVX2M U14 ( .A(A[1]), .Y(n31) );
  INVX2M U15 ( .A(B[0]), .Y(n34) );
  INVX2M U16 ( .A(B[2]), .Y(n36) );
  INVX2M U17 ( .A(A[7]), .Y(n33) );
  INVX2M U18 ( .A(B[3]), .Y(n38) );
  INVX2M U19 ( .A(ALU_FUN[1]), .Y(n41) );
  INVX2M U20 ( .A(ALU_FUN[0]), .Y(n42) );
  NOR2X1M U21 ( .A(n33), .B(B[7]), .Y(n27) );
  NAND2BX1M U22 ( .AN(B[4]), .B(A[4]), .Y(n20) );
  NAND2BX1M U23 ( .AN(A[4]), .B(B[4]), .Y(n7) );
  CLKNAND2X2M U24 ( .A(n20), .B(n7), .Y(n22) );
  NOR2X1M U25 ( .A(n38), .B(A[3]), .Y(n17) );
  NOR2X1M U26 ( .A(n36), .B(A[2]), .Y(n4) );
  NOR2X1M U27 ( .A(n34), .B(A[0]), .Y(n1) );
  CLKNAND2X2M U28 ( .A(A[2]), .B(n36), .Y(n19) );
  NAND2BX1M U29 ( .AN(n4), .B(n19), .Y(n14) );
  AOI21X1M U30 ( .A0(n1), .A1(n31), .B0(B[1]), .Y(n2) );
  AOI211X1M U31 ( .A0(A[1]), .A1(n35), .B0(n14), .C0(n2), .Y(n3) );
  CLKNAND2X2M U32 ( .A(A[3]), .B(n38), .Y(n18) );
  OAI31X1M U33 ( .A0(n17), .A1(n4), .A2(n3), .B0(n18), .Y(n8) );
  NAND2BX1M U34 ( .AN(A[5]), .B(B[5]), .Y(n25) );
  OAI211X1M U35 ( .A0(n22), .A1(n8), .B0(n7), .C0(n25), .Y(n9) );
  NAND2BX1M U36 ( .AN(B[5]), .B(A[5]), .Y(n21) );
  XNOR2X1M U37 ( .A(A[6]), .B(B[6]), .Y(n24) );
  AOI32X1M U38 ( .A0(n9), .A1(n21), .A2(n24), .B0(B[6]), .B1(n32), .Y(n12) );
  CLKNAND2X2M U39 ( .A(B[7]), .B(n33), .Y(n28) );
  OAI21X1M U40 ( .A0(n27), .A1(n12), .B0(n28), .Y(N20) );
  CLKNAND2X2M U41 ( .A(A[0]), .B(n34), .Y(n15) );
  OA21X1M U42 ( .A0(n15), .A1(n31), .B0(B[1]), .Y(n13) );
  AOI211X1M U43 ( .A0(n15), .A1(n31), .B0(n14), .C0(n13), .Y(n16) );
  AOI31X1M U44 ( .A0(n37), .A1(n19), .A2(n18), .B0(n17), .Y(n23) );
  OAI2B11X1M U45 ( .A1N(n23), .A0(n22), .B0(n21), .C0(n20), .Y(n26) );
  AOI32X1M U46 ( .A0(n26), .A1(n25), .A2(n24), .B0(A[6]), .B1(n39), .Y(n29) );
  AOI2B1X1M U47 ( .A1N(n29), .A0(n28), .B0(n27), .Y(n30) );
  CLKINVX1M U48 ( .A(n30), .Y(N19) );
  NOR2X1M U49 ( .A(N20), .B(N19), .Y(N18) );
endmodule



    module ALU_TOP_IN_DATA_WIDTH8_ARITHMETIC_WIDTH16_LOGIC_WIDTH8_SHIFT_WIDTH8_CMP_WIDTH2_test_1 ( 
        A, B, ALU_FUN, ALU_EN, CLK, RST, ALU_OUT, OUT_VALID, test_si, test_so, 
        test_se );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input ALU_EN, CLK, RST, test_si, test_se;
  output OUT_VALID, test_so;
  wire   Arith_Enable, Logic_Enable, Shift_Enable, CMP_Enable, start_reg, n1,
         n2, n3, n5, n6, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n26, n28, n30, n32, n34, n36, n38, n40, n42,
         n44, n46, n48, n50, n52, n54, n56, n4, n7, n58, n59, n60, n63;
  wire   [15:0] Arith_OUT;
  wire   [7:0] Logic_OUT;
  wire   [7:0] Shift_OUT;
  wire   [1:0] CMP_OUT;
  assign test_so = n60;

  SDFFRQX2M \ALU_OUT_reg[15]  ( .D(n56), .SI(ALU_OUT[14]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[15]) );
  SDFFRQX2M \ALU_OUT_reg[14]  ( .D(n54), .SI(ALU_OUT[13]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[14]) );
  SDFFRQX2M \ALU_OUT_reg[13]  ( .D(n52), .SI(ALU_OUT[12]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[13]) );
  SDFFRQX2M \ALU_OUT_reg[12]  ( .D(n50), .SI(ALU_OUT[11]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[12]) );
  SDFFRQX2M \ALU_OUT_reg[11]  ( .D(n48), .SI(ALU_OUT[10]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[11]) );
  SDFFRQX2M \ALU_OUT_reg[10]  ( .D(n46), .SI(ALU_OUT[9]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[10]) );
  SDFFRQX2M \ALU_OUT_reg[9]  ( .D(n44), .SI(ALU_OUT[8]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[9]) );
  SDFFRQX2M \ALU_OUT_reg[8]  ( .D(n42), .SI(ALU_OUT[7]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[8]) );
  SDFFRQX2M \ALU_OUT_reg[7]  ( .D(n40), .SI(ALU_OUT[6]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[7]) );
  SDFFRQX2M \ALU_OUT_reg[6]  ( .D(n38), .SI(ALU_OUT[5]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[6]) );
  SDFFRQX2M \ALU_OUT_reg[5]  ( .D(n36), .SI(ALU_OUT[4]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[5]) );
  SDFFRQX2M \ALU_OUT_reg[4]  ( .D(n34), .SI(ALU_OUT[3]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[4]) );
  SDFFRQX2M \ALU_OUT_reg[3]  ( .D(n32), .SI(ALU_OUT[2]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[3]) );
  SDFFRQX2M \ALU_OUT_reg[2]  ( .D(n30), .SI(ALU_OUT[1]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[2]) );
  SDFFRQX2M \ALU_OUT_reg[1]  ( .D(n28), .SI(ALU_OUT[0]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(ALU_OUT[1]) );
  SDFFRQX2M \ALU_OUT_reg[0]  ( .D(n26), .SI(test_si), .SE(n63), .CK(CLK), .RN(
        n7), .Q(ALU_OUT[0]) );
  SDFFRQX2M start_reg_reg ( .D(ALU_EN), .SI(Shift_OUT[7]), .SE(n63), .CK(CLK), 
        .RN(n7), .Q(start_reg) );
  SDFFRQX2M OUT_VALID_reg ( .D(start_reg), .SI(Logic_OUT[7]), .SE(n63), .CK(
        CLK), .RN(n7), .Q(OUT_VALID) );
  AND2X2M U3 ( .A(n11), .B(Shift_Enable), .Y(n6) );
  NOR3BX2M U4 ( .AN(Logic_Enable), .B(n60), .C(Arith_Enable), .Y(n5) );
  NOR3X2M U5 ( .A(Arith_Enable), .B(Logic_Enable), .C(n60), .Y(n11) );
  BUFX2M U6 ( .A(n3), .Y(n4) );
  NOR2BX2M U7 ( .AN(Arith_Enable), .B(n60), .Y(n3) );
  INVX2M U8 ( .A(n10), .Y(n59) );
  NAND3BX2M U9 ( .AN(Shift_Enable), .B(n11), .C(CMP_Enable), .Y(n10) );
  INVX4M U10 ( .A(n58), .Y(n7) );
  INVX2M U11 ( .A(RST), .Y(n58) );
  NAND2X2M U12 ( .A(n1), .B(n2), .Y(n26) );
  AOI22X1M U13 ( .A0(Shift_OUT[0]), .A1(n6), .B0(ALU_OUT[0]), .B1(n60), .Y(n1)
         );
  AOI222X1M U14 ( .A0(Arith_OUT[0]), .A1(n4), .B0(CMP_OUT[0]), .B1(n59), .C0(
        Logic_OUT[0]), .C1(n5), .Y(n2) );
  NAND2X2M U15 ( .A(n8), .B(n9), .Y(n28) );
  AOI22X1M U16 ( .A0(Shift_OUT[1]), .A1(n6), .B0(ALU_OUT[1]), .B1(n60), .Y(n8)
         );
  AOI222X1M U17 ( .A0(Arith_OUT[1]), .A1(n4), .B0(CMP_OUT[1]), .B1(n59), .C0(
        Logic_OUT[1]), .C1(n5), .Y(n9) );
  NAND2X2M U18 ( .A(n12), .B(n13), .Y(n30) );
  AOI22X1M U19 ( .A0(Shift_OUT[2]), .A1(n6), .B0(ALU_OUT[2]), .B1(n60), .Y(n12) );
  AOI22X1M U20 ( .A0(Logic_OUT[2]), .A1(n5), .B0(Arith_OUT[2]), .B1(n4), .Y(
        n13) );
  NAND2X2M U21 ( .A(n14), .B(n15), .Y(n32) );
  AOI22X1M U22 ( .A0(Shift_OUT[3]), .A1(n6), .B0(ALU_OUT[3]), .B1(n60), .Y(n14) );
  AOI22X1M U23 ( .A0(Logic_OUT[3]), .A1(n5), .B0(Arith_OUT[3]), .B1(n4), .Y(
        n15) );
  NAND2X2M U24 ( .A(n16), .B(n17), .Y(n34) );
  AOI22X1M U25 ( .A0(Shift_OUT[4]), .A1(n6), .B0(ALU_OUT[4]), .B1(n60), .Y(n16) );
  AOI22X1M U26 ( .A0(Logic_OUT[4]), .A1(n5), .B0(Arith_OUT[4]), .B1(n4), .Y(
        n17) );
  NAND2X2M U27 ( .A(n18), .B(n19), .Y(n36) );
  AOI22X1M U28 ( .A0(Shift_OUT[5]), .A1(n6), .B0(ALU_OUT[5]), .B1(n60), .Y(n18) );
  AOI22X1M U29 ( .A0(Logic_OUT[5]), .A1(n5), .B0(Arith_OUT[5]), .B1(n4), .Y(
        n19) );
  NAND2X2M U30 ( .A(n20), .B(n21), .Y(n38) );
  AOI22X1M U31 ( .A0(Shift_OUT[6]), .A1(n6), .B0(ALU_OUT[6]), .B1(n60), .Y(n20) );
  AOI22X1M U32 ( .A0(Logic_OUT[6]), .A1(n5), .B0(Arith_OUT[6]), .B1(n4), .Y(
        n21) );
  NAND2X2M U33 ( .A(n22), .B(n23), .Y(n40) );
  AOI22X1M U34 ( .A0(Shift_OUT[7]), .A1(n6), .B0(ALU_OUT[7]), .B1(n60), .Y(n22) );
  AOI22X1M U35 ( .A0(Logic_OUT[7]), .A1(n5), .B0(Arith_OUT[7]), .B1(n4), .Y(
        n23) );
  AO22X1M U36 ( .A0(ALU_OUT[8]), .A1(n60), .B0(Arith_OUT[8]), .B1(n4), .Y(n42)
         );
  AO22X1M U37 ( .A0(ALU_OUT[9]), .A1(n60), .B0(Arith_OUT[9]), .B1(n4), .Y(n44)
         );
  AO22X1M U38 ( .A0(ALU_OUT[10]), .A1(n60), .B0(Arith_OUT[10]), .B1(n4), .Y(
        n46) );
  AO22X1M U39 ( .A0(ALU_OUT[11]), .A1(n60), .B0(Arith_OUT[11]), .B1(n4), .Y(
        n48) );
  AO22X1M U40 ( .A0(ALU_OUT[12]), .A1(n60), .B0(Arith_OUT[12]), .B1(n4), .Y(
        n50) );
  AO22X1M U41 ( .A0(ALU_OUT[13]), .A1(n60), .B0(Arith_OUT[13]), .B1(n4), .Y(
        n52) );
  AO22X1M U60 ( .A0(ALU_OUT[14]), .A1(n60), .B0(Arith_OUT[14]), .B1(n4), .Y(
        n54) );
  AO22X1M U61 ( .A0(ALU_OUT[15]), .A1(n60), .B0(Arith_OUT[15]), .B1(n4), .Y(
        n56) );
  INVX2M U62 ( .A(start_reg), .Y(n60) );
  DLY1X1M U63 ( .A(test_se), .Y(n63) );
  DECODER_2x4 DEC ( .ALU_FUN(ALU_FUN[3:2]), .Arith_Enable(Arith_Enable), 
        .Logic_Enable(Logic_Enable), .Shift_Enable(Shift_Enable), .CMP_Enable(
        CMP_Enable) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_test_1 ARITH ( .A(A), .B(B), 
        .ALU_FUN(ALU_FUN[1:0]), .Arith_Enable(Arith_Enable), .CLK(CLK), .RST(
        n7), .Arith_OUT(Arith_OUT), .test_si(ALU_OUT[15]), .test_se(test_se)
         );
  LOGIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8_test_1 LOGIC ( .A(A), .B(B), 
        .ALU_FUN(ALU_FUN[1:0]), .Logic_Enable(Logic_Enable), .CLK(CLK), .RST(
        n7), .Logic_OUT(Logic_OUT), .test_si(CMP_OUT[1]), .test_se(test_se) );
  SHIFT_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8_test_1 SHIFT ( .A(A), .B(B), 
        .ALU_FUN(ALU_FUN[1:0]), .Shift_Enable(Shift_Enable), .CLK(CLK), .RST(
        n7), .Shift_OUT(Shift_OUT), .test_si(OUT_VALID), .test_se(test_se) );
  CMP_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH2_test_1 CMP ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CMP_Enable(CMP_Enable), .CLK(CLK), .RST(n7), .CMP_OUT(
        CMP_OUT), .test_si(Arith_OUT[15]), .test_se(n63) );
endmodule


module SYS_CTRL_DATA_WIDTH8_ALU_OUT_WIDTH16_test_1 ( CLK, RST, ALU_OUT, 
        OUT_VALID, RdData, RdData_Valid, RX_P_DATA, RX_D_VLD, FIFO_FULL, 
        ALU_FUN, ALU_EN, CLK_EN, Address, WrEn, RdEn, WrData, TX_P_DATA, 
        TX_D_VLD, clk_div_en, test_si2, test_si1, test_so2, test_so1, test_se
 );
  input [15:0] ALU_OUT;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_VALID, RdData_Valid, RX_D_VLD, FIFO_FULL, test_si2,
         test_si1, test_se;
  output ALU_EN, CLK_EN, WrEn, RdEn, TX_D_VLD, clk_div_en, test_so2, test_so1;
  wire   rx_valid, send_cnt, result_is_alu, N152, N154, N155, N156, n2, n10,
         n11, n12, n13, n14, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n33, n34, n35, n36, n38, n39, n40, n41, n42,
         n43, n44, n45, n48, n50, n51, n54, n55, n56, n59, n60, n61, n62, n64,
         n65, n66, n68, n69, n70, n72, n73, n74, n75, n76, n77, n78, n79, n80,
         n126, n128, n130, n132, n134, n136, n138, n140, n142, n143, n144,
         n145, n146, n147, n148, n149, n150, n151, n152, n153, n154, n155,
         n156, n157, n158, n159, n160, n161, n162, n163, n164, n165, n166,
         n167, n168, n169, n170, n171, n172, n173, n174, n175, n176, n177,
         n178, n179, n180, n4, n5, n6, n7, n8, n9, n15, n31, n32, n37, n46,
         n47, n49, n52, n53, n57, n58, n63, n67, n71, n181, n182, n183, n184,
         n185, n186, n187, n188, n189, n190, n191, n196;
  wire   [7:0] rx_sample;
  wire   [2:0] current_state;
  wire   [1:0] frame_cnt;
  wire   [7:0] read_data_reg;
  assign test_so1 = frame_cnt[1];
  assign test_so2 = n190;

  SDFFRQX2M \read_data_reg_reg[7]  ( .D(n162), .SI(read_data_reg[6]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[7]) );
  SDFFRQX2M \read_data_reg_reg[6]  ( .D(n163), .SI(read_data_reg[5]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[6]) );
  SDFFRQX2M \read_data_reg_reg[5]  ( .D(n164), .SI(read_data_reg[4]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[5]) );
  SDFFRQX2M \read_data_reg_reg[4]  ( .D(n165), .SI(read_data_reg[3]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[4]) );
  SDFFRQX2M \read_data_reg_reg[3]  ( .D(n166), .SI(read_data_reg[2]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[3]) );
  SDFFRQX2M \read_data_reg_reg[2]  ( .D(n167), .SI(read_data_reg[1]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[2]) );
  SDFFRQX2M \read_data_reg_reg[1]  ( .D(n168), .SI(read_data_reg[0]), .SE(n196), .CK(CLK), .RN(n8), .Q(read_data_reg[1]) );
  SDFFRQX2M \read_data_reg_reg[0]  ( .D(n169), .SI(test_si2), .SE(n196), .CK(
        CLK), .RN(n8), .Q(read_data_reg[0]) );
  SDFFRQX2M \rx_sample_reg[4]  ( .D(n134), .SI(n67), .SE(n196), .CK(CLK), .RN(
        n7), .Q(rx_sample[4]) );
  SDFFRQX2M \TX_P_DATA_reg[7]  ( .D(n150), .SI(TX_P_DATA[6]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[7]) );
  SDFFRQX2M \TX_P_DATA_reg[6]  ( .D(n151), .SI(TX_P_DATA[5]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[6]) );
  SDFFRQX2M \TX_P_DATA_reg[5]  ( .D(n152), .SI(TX_P_DATA[4]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[5]) );
  SDFFRQX2M \TX_P_DATA_reg[4]  ( .D(n153), .SI(TX_P_DATA[3]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[4]) );
  SDFFRQX2M \TX_P_DATA_reg[3]  ( .D(n154), .SI(TX_P_DATA[2]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[3]) );
  SDFFRQX2M \TX_P_DATA_reg[2]  ( .D(n155), .SI(TX_P_DATA[1]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[2]) );
  SDFFRQX2M \TX_P_DATA_reg[1]  ( .D(n156), .SI(TX_P_DATA[0]), .SE(n196), .CK(
        CLK), .RN(n9), .Q(TX_P_DATA[1]) );
  SDFFRQX2M \TX_P_DATA_reg[0]  ( .D(n157), .SI(TX_D_VLD), .SE(n196), .CK(CLK), 
        .RN(n9), .Q(TX_P_DATA[0]) );
  SDFFRQX2M RdEn_reg ( .D(N152), .SI(CLK_EN), .SE(n196), .CK(CLK), .RN(n9), 
        .Q(RdEn) );
  SDFFRQX2M \rx_sample_reg[5]  ( .D(n136), .SI(n63), .SE(n196), .CK(CLK), .RN(
        n7), .Q(rx_sample[5]) );
  SDFFRQX2M TX_D_VLD_reg ( .D(N156), .SI(RdEn), .SE(n196), .CK(CLK), .RN(n8), 
        .Q(TX_D_VLD) );
  SDFFRQX2M \rx_sample_reg[1]  ( .D(n128), .SI(n182), .SE(n196), .CK(CLK), 
        .RN(n7), .Q(rx_sample[1]) );
  SDFFRQX2M \rx_sample_reg[7]  ( .D(n140), .SI(n57), .SE(test_se), .CK(CLK), 
        .RN(n7), .Q(rx_sample[7]) );
  SDFFRQX2M \rx_sample_reg[3]  ( .D(n132), .SI(n71), .SE(test_se), .CK(CLK), 
        .RN(n7), .Q(rx_sample[3]) );
  SDFFRQX2M \rx_sample_reg[6]  ( .D(n138), .SI(n58), .SE(test_se), .CK(CLK), 
        .RN(n7), .Q(rx_sample[6]) );
  SDFFRQX2M \rx_sample_reg[2]  ( .D(n130), .SI(n181), .SE(test_se), .CK(CLK), 
        .RN(n7), .Q(rx_sample[2]) );
  SDFFRQX2M \rx_sample_reg[0]  ( .D(n126), .SI(result_is_alu), .SE(test_se), 
        .CK(CLK), .RN(n7), .Q(rx_sample[0]) );
  SDFFRQX2M \WrData_reg[6]  ( .D(n143), .SI(WrData[5]), .SE(test_se), .CK(CLK), 
        .RN(n15), .Q(WrData[6]) );
  SDFFRQX2M \WrData_reg[4]  ( .D(n145), .SI(WrData[3]), .SE(test_se), .CK(CLK), 
        .RN(n15), .Q(WrData[4]) );
  SDFFRQX2M \WrData_reg[3]  ( .D(n146), .SI(WrData[2]), .SE(test_se), .CK(CLK), 
        .RN(n15), .Q(WrData[3]) );
  SDFFRQX2M \WrData_reg[2]  ( .D(n147), .SI(WrData[1]), .SE(test_se), .CK(CLK), 
        .RN(n31), .Q(WrData[2]) );
  SDFFRQX2M \WrData_reg[1]  ( .D(n148), .SI(WrData[0]), .SE(test_se), .CK(CLK), 
        .RN(n31), .Q(WrData[1]) );
  SDFFRQX2M \WrData_reg[0]  ( .D(n149), .SI(TX_P_DATA[7]), .SE(test_se), .CK(
        CLK), .RN(n31), .Q(WrData[0]) );
  SDFFRQX2M \WrData_reg[7]  ( .D(n142), .SI(WrData[6]), .SE(test_se), .CK(CLK), 
        .RN(n31), .Q(WrData[7]) );
  SDFFRQX2M \WrData_reg[5]  ( .D(n144), .SI(WrData[4]), .SE(test_se), .CK(CLK), 
        .RN(n31), .Q(WrData[5]) );
  SDFFRQX2M result_is_alu_reg ( .D(n175), .SI(read_data_reg[7]), .SE(test_se), 
        .CK(CLK), .RN(n8), .Q(result_is_alu) );
  SDFFRQX2M \Address_reg[2]  ( .D(n171), .SI(Address[1]), .SE(test_se), .CK(
        CLK), .RN(n9), .Q(Address[2]) );
  SDFFRQX2M \Address_reg[3]  ( .D(n170), .SI(Address[2]), .SE(test_se), .CK(
        CLK), .RN(n9), .Q(Address[3]) );
  SDFFRQX2M \frame_cnt_reg[1]  ( .D(n176), .SI(n183), .SE(test_se), .CK(CLK), 
        .RN(n9), .Q(frame_cnt[1]) );
  SDFFRQX2M \Address_reg[1]  ( .D(n172), .SI(Address[0]), .SE(test_se), .CK(
        CLK), .RN(n15), .Q(Address[1]) );
  SDFFRQX2M \Address_reg[0]  ( .D(n173), .SI(ALU_FUN[3]), .SE(test_se), .CK(
        CLK), .RN(n15), .Q(Address[0]) );
  SDFFRQX2M \frame_cnt_reg[0]  ( .D(n180), .SI(n187), .SE(test_se), .CK(CLK), 
        .RN(n7), .Q(frame_cnt[0]) );
  SDFFRQX2M WrEn_reg ( .D(n52), .SI(WrData[7]), .SE(test_se), .CK(CLK), .RN(
        n15), .Q(WrEn) );
  SDFFRQX2M \ALU_FUN_reg[3]  ( .D(n158), .SI(ALU_FUN[2]), .SE(test_se), .CK(
        CLK), .RN(n15), .Q(ALU_FUN[3]) );
  SDFFRQX2M send_cnt_reg ( .D(n174), .SI(rx_valid), .SE(test_se), .CK(CLK), 
        .RN(n8), .Q(send_cnt) );
  SDFFRQX2M \current_state_reg[2]  ( .D(n179), .SI(n189), .SE(test_se), .CK(
        CLK), .RN(n7), .Q(current_state[2]) );
  SDFFRQX2M rx_valid_reg ( .D(n4), .SI(n53), .SE(test_se), .CK(CLK), .RN(n7), 
        .Q(rx_valid) );
  SDFFRQX2M \ALU_FUN_reg[2]  ( .D(n159), .SI(ALU_FUN[1]), .SE(test_se), .CK(
        CLK), .RN(n15), .Q(ALU_FUN[2]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(n177), .SI(current_state[0]), .SE(
        test_se), .CK(CLK), .RN(n8), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(n178), .SI(WrEn), .SE(test_se), .CK(
        CLK), .RN(n7), .Q(current_state[0]) );
  SDFFRQX2M CLK_EN_reg ( .D(N154), .SI(Address[3]), .SE(test_se), .CK(CLK), 
        .RN(n15), .Q(CLK_EN) );
  SDFFRQX2M ALU_EN_reg ( .D(N155), .SI(test_si1), .SE(test_se), .CK(CLK), .RN(
        n15), .Q(ALU_EN) );
  SDFFRQX2M \ALU_FUN_reg[0]  ( .D(n161), .SI(ALU_EN), .SE(test_se), .CK(CLK), 
        .RN(n15), .Q(ALU_FUN[0]) );
  SDFFRQX2M \ALU_FUN_reg[1]  ( .D(n160), .SI(ALU_FUN[0]), .SE(test_se), .CK(
        CLK), .RN(n15), .Q(ALU_FUN[1]) );
  BUFX2M U5 ( .A(RX_D_VLD), .Y(n4) );
  INVX2M U6 ( .A(n77), .Y(n184) );
  INVX2M U7 ( .A(n54), .Y(n49) );
  INVX2M U8 ( .A(n2), .Y(n52) );
  BUFX2M U9 ( .A(n5), .Y(n9) );
  BUFX2M U10 ( .A(n5), .Y(n8) );
  BUFX2M U11 ( .A(n5), .Y(n7) );
  BUFX2M U12 ( .A(n6), .Y(n15) );
  BUFX2M U13 ( .A(n6), .Y(n31) );
  NOR2X2M U14 ( .A(n190), .B(n30), .Y(n13) );
  INVX2M U15 ( .A(n55), .Y(n32) );
  INVX2M U16 ( .A(N156), .Y(n37) );
  NAND3X2M U17 ( .A(n182), .B(n63), .C(n65), .Y(n59) );
  NOR3X2M U18 ( .A(n181), .B(n58), .C(n70), .Y(n60) );
  AO21XLM U19 ( .A0(n39), .A1(n40), .B0(n35), .Y(n34) );
  NAND3X2M U20 ( .A(n189), .B(n187), .C(n188), .Y(n77) );
  INVX2M U21 ( .A(n33), .Y(n185) );
  INVX2M U22 ( .A(n38), .Y(n186) );
  AND2X2M U23 ( .A(n39), .B(n38), .Y(n42) );
  OAI32X1M U24 ( .A0(n78), .A1(n42), .A2(n49), .B0(n183), .B1(n54), .Y(n180)
         );
  NAND2X2M U25 ( .A(n183), .B(n191), .Y(n78) );
  OAI32X1M U26 ( .A0(n38), .A1(n49), .A2(n183), .B0(n191), .B1(n54), .Y(n176)
         );
  NAND2BX2M U27 ( .AN(n43), .B(n80), .Y(n2) );
  OAI21X2M U28 ( .A0(n39), .A1(n183), .B0(n38), .Y(n80) );
  OAI211X2M U29 ( .A0(n42), .A1(n43), .B0(n77), .C0(n79), .Y(n54) );
  INVX2M U30 ( .A(N155), .Y(n47) );
  NAND2X2M U31 ( .A(n40), .B(n51), .Y(n62) );
  NAND2X2M U32 ( .A(n51), .B(n47), .Y(N154) );
  BUFX2M U33 ( .A(RST), .Y(n5) );
  BUFX2M U34 ( .A(RST), .Y(n6) );
  NOR4BX1M U35 ( .AN(n75), .B(n14), .C(N155), .D(n76), .Y(n55) );
  OAI32X1M U36 ( .A0(n183), .A1(n39), .A2(n43), .B0(n44), .B1(n188), .Y(n76)
         );
  AOI221XLM U37 ( .A0(n184), .A1(rx_valid), .B0(send_cnt), .B1(N156), .C0(n48), 
        .Y(n75) );
  NOR3X2M U38 ( .A(current_state[0]), .B(FIFO_FULL), .C(n44), .Y(N156) );
  NOR4BX1M U39 ( .AN(n74), .B(rx_sample[1]), .C(rx_sample[5]), .D(n55), .Y(n65) );
  NOR3X2M U40 ( .A(n70), .B(n57), .C(n71), .Y(n74) );
  OAI32X1M U41 ( .A0(n44), .A1(send_cnt), .A2(n45), .B0(n190), .B1(n46), .Y(
        n174) );
  INVX2M U42 ( .A(n45), .Y(n46) );
  NOR3BX2M U43 ( .AN(n30), .B(n48), .C(n184), .Y(n45) );
  NOR2X2M U44 ( .A(n37), .B(result_is_alu), .Y(n14) );
  OAI221X1M U45 ( .A0(n55), .A1(n56), .B0(n189), .B1(n32), .C0(n59), .Y(n177)
         );
  AOI31X2M U46 ( .A0(n60), .A1(rx_sample[0]), .A2(n61), .B0(n62), .Y(n56) );
  NOR3X2M U47 ( .A(n63), .B(rx_sample[6]), .C(rx_sample[2]), .Y(n61) );
  NOR2X2M U48 ( .A(n30), .B(send_cnt), .Y(n12) );
  OAI211X2M U49 ( .A0(n188), .A1(n32), .B0(n64), .C0(n59), .Y(n178) );
  OAI31X1M U50 ( .A0(n66), .A1(n186), .A2(n68), .B0(n32), .Y(n64) );
  NOR3BX2M U51 ( .AN(n60), .B(n69), .C(rx_sample[0]), .Y(n66) );
  NAND3X2M U52 ( .A(n63), .B(n57), .C(n71), .Y(n69) );
  OAI211X2M U53 ( .A0(n187), .A1(n32), .B0(n72), .C0(n73), .Y(n179) );
  OAI21X2M U54 ( .A0(n186), .A1(n62), .B0(n32), .Y(n72) );
  AOI31X2M U55 ( .A0(rx_sample[0]), .A1(rx_sample[4]), .A2(n65), .B0(n68), .Y(
        n73) );
  NAND2X2M U56 ( .A(result_is_alu), .B(N156), .Y(n30) );
  OAI2BB2X1M U57 ( .B0(n50), .B1(n51), .A0N(result_is_alu), .A1N(n50), .Y(n175) );
  NOR3X2M U58 ( .A(n184), .B(n13), .C(n48), .Y(n50) );
  NAND2X2M U59 ( .A(n28), .B(n29), .Y(n157) );
  AOI22X1M U60 ( .A0(read_data_reg[0]), .A1(n14), .B0(TX_P_DATA[0]), .B1(n37), 
        .Y(n28) );
  AOI22X1M U61 ( .A0(ALU_OUT[0]), .A1(n12), .B0(ALU_OUT[8]), .B1(n13), .Y(n29)
         );
  NAND2X2M U62 ( .A(n26), .B(n27), .Y(n156) );
  AOI22X1M U63 ( .A0(read_data_reg[1]), .A1(n14), .B0(TX_P_DATA[1]), .B1(n37), 
        .Y(n26) );
  AOI22X1M U64 ( .A0(ALU_OUT[1]), .A1(n12), .B0(ALU_OUT[9]), .B1(n13), .Y(n27)
         );
  NAND2X2M U65 ( .A(n24), .B(n25), .Y(n155) );
  AOI22X1M U66 ( .A0(read_data_reg[2]), .A1(n14), .B0(TX_P_DATA[2]), .B1(n37), 
        .Y(n24) );
  AOI22X1M U67 ( .A0(ALU_OUT[2]), .A1(n12), .B0(ALU_OUT[10]), .B1(n13), .Y(n25) );
  NAND2X2M U68 ( .A(n22), .B(n23), .Y(n154) );
  AOI22X1M U69 ( .A0(read_data_reg[3]), .A1(n14), .B0(TX_P_DATA[3]), .B1(n37), 
        .Y(n22) );
  AOI22X1M U70 ( .A0(ALU_OUT[3]), .A1(n12), .B0(ALU_OUT[11]), .B1(n13), .Y(n23) );
  NAND2X2M U71 ( .A(n20), .B(n21), .Y(n153) );
  AOI22X1M U72 ( .A0(read_data_reg[4]), .A1(n14), .B0(TX_P_DATA[4]), .B1(n37), 
        .Y(n20) );
  AOI22X1M U73 ( .A0(ALU_OUT[4]), .A1(n12), .B0(ALU_OUT[12]), .B1(n13), .Y(n21) );
  NAND2X2M U74 ( .A(n18), .B(n19), .Y(n152) );
  AOI22X1M U75 ( .A0(read_data_reg[5]), .A1(n14), .B0(TX_P_DATA[5]), .B1(n37), 
        .Y(n18) );
  AOI22X1M U76 ( .A0(ALU_OUT[5]), .A1(n12), .B0(ALU_OUT[13]), .B1(n13), .Y(n19) );
  NAND2X2M U77 ( .A(n16), .B(n17), .Y(n151) );
  AOI22X1M U78 ( .A0(read_data_reg[6]), .A1(n14), .B0(TX_P_DATA[6]), .B1(n37), 
        .Y(n16) );
  AOI22X1M U79 ( .A0(ALU_OUT[6]), .A1(n12), .B0(ALU_OUT[14]), .B1(n13), .Y(n17) );
  NAND2X2M U80 ( .A(n10), .B(n11), .Y(n150) );
  AOI22X1M U81 ( .A0(read_data_reg[7]), .A1(n14), .B0(TX_P_DATA[7]), .B1(n37), 
        .Y(n10) );
  AOI22X1M U82 ( .A0(ALU_OUT[7]), .A1(n12), .B0(ALU_OUT[15]), .B1(n13), .Y(n11) );
  NOR2BX2M U83 ( .AN(RdData_Valid), .B(n40), .Y(n33) );
  OAI2BB2X1M U84 ( .B0(n79), .B1(n191), .A0N(rx_valid), .A1N(n68), .Y(N155) );
  OAI2B1X2M U85 ( .A1N(OUT_VALID), .A0(n51), .B0(n185), .Y(n48) );
  NOR3X2M U86 ( .A(current_state[0]), .B(current_state[1]), .C(n187), .Y(n68)
         );
  NOR2X2M U87 ( .A(n41), .B(N152), .Y(n35) );
  AOI211X2M U88 ( .A0(n38), .A1(frame_cnt[0]), .B0(n42), .C0(n43), .Y(n41) );
  NAND3X2M U89 ( .A(current_state[0]), .B(n189), .C(current_state[2]), .Y(n51)
         );
  NAND3X2M U90 ( .A(n188), .B(n187), .C(current_state[1]), .Y(n40) );
  NAND3X2M U91 ( .A(current_state[0]), .B(n187), .C(current_state[1]), .Y(n38)
         );
  INVX2M U92 ( .A(current_state[2]), .Y(n187) );
  NAND3X2M U93 ( .A(rx_sample[3]), .B(rx_sample[7]), .C(n184), .Y(n70) );
  OAI2BB2X1M U94 ( .B0(n181), .B1(n34), .A0N(Address[1]), .A1N(n35), .Y(n172)
         );
  OAI2BB2X1M U95 ( .B0(n71), .B1(n34), .A0N(Address[2]), .A1N(n35), .Y(n171)
         );
  OAI2BB2X1M U96 ( .B0(n67), .B1(n34), .A0N(Address[3]), .A1N(n35), .Y(n170)
         );
  NAND3X2M U97 ( .A(n189), .B(n187), .C(current_state[0]), .Y(n39) );
  INVX2M U98 ( .A(current_state[0]), .Y(n188) );
  INVX2M U99 ( .A(current_state[1]), .Y(n189) );
  NAND2X2M U100 ( .A(current_state[2]), .B(current_state[1]), .Y(n44) );
  NAND2X2M U101 ( .A(rx_valid), .B(n191), .Y(n43) );
  NAND3X2M U102 ( .A(rx_valid), .B(n183), .C(n186), .Y(n79) );
  INVX2M U103 ( .A(frame_cnt[0]), .Y(n183) );
  INVX2M U104 ( .A(frame_cnt[1]), .Y(n191) );
  AO21XLM U105 ( .A0(Address[0]), .A1(n35), .B0(n36), .Y(n173) );
  OAI32X1M U106 ( .A0(n183), .A1(n35), .A2(n38), .B0(n34), .B1(n182), .Y(n36)
         );
  NOR2BX2M U107 ( .AN(rx_valid), .B(n40), .Y(N152) );
  OAI2BB2X1M U108 ( .B0(n2), .B1(n58), .A0N(WrData[5]), .A1N(n2), .Y(n144) );
  OAI2BB2X1M U109 ( .B0(n2), .B1(n182), .A0N(WrData[0]), .A1N(n2), .Y(n149) );
  OAI2BB2X1M U110 ( .B0(n2), .B1(n181), .A0N(WrData[1]), .A1N(n2), .Y(n148) );
  OAI2BB2X1M U111 ( .B0(n2), .B1(n71), .A0N(WrData[2]), .A1N(n2), .Y(n147) );
  OAI2BB2X1M U112 ( .B0(n2), .B1(n67), .A0N(WrData[3]), .A1N(n2), .Y(n146) );
  OAI2BB2X1M U113 ( .B0(n2), .B1(n63), .A0N(WrData[4]), .A1N(n2), .Y(n145) );
  OAI2BB2X1M U114 ( .B0(n2), .B1(n57), .A0N(WrData[6]), .A1N(n2), .Y(n143) );
  OAI2BB2X1M U115 ( .B0(n53), .B1(n2), .A0N(WrData[7]), .A1N(n2), .Y(n142) );
  OAI2BB2X1M U116 ( .B0(n4), .B1(n53), .A0N(RX_P_DATA[7]), .A1N(n4), .Y(n140)
         );
  OAI2BB2X1M U117 ( .B0(n4), .B1(n58), .A0N(RX_P_DATA[5]), .A1N(n4), .Y(n136)
         );
  OAI2BB2X1M U118 ( .B0(n47), .B1(n67), .A0N(ALU_FUN[3]), .A1N(n47), .Y(n158)
         );
  OAI2BB2X1M U119 ( .B0(n4), .B1(n67), .A0N(RX_P_DATA[3]), .A1N(n4), .Y(n132)
         );
  OAI2BB2X1M U120 ( .B0(n47), .B1(n182), .A0N(ALU_FUN[0]), .A1N(n47), .Y(n161)
         );
  OAI2BB2X1M U121 ( .B0(n4), .B1(n182), .A0N(RX_P_DATA[0]), .A1N(n4), .Y(n126)
         );
  OAI2BB2X1M U122 ( .B0(n4), .B1(n57), .A0N(RX_P_DATA[6]), .A1N(n4), .Y(n138)
         );
  OAI2BB2X1M U123 ( .B0(n47), .B1(n181), .A0N(ALU_FUN[1]), .A1N(n47), .Y(n160)
         );
  OAI2BB2X1M U124 ( .B0(n4), .B1(n181), .A0N(RX_P_DATA[1]), .A1N(n4), .Y(n128)
         );
  OAI2BB2X1M U125 ( .B0(n47), .B1(n71), .A0N(ALU_FUN[2]), .A1N(n47), .Y(n159)
         );
  OAI2BB2X1M U126 ( .B0(n4), .B1(n71), .A0N(RX_P_DATA[2]), .A1N(n4), .Y(n130)
         );
  OAI2BB2X1M U127 ( .B0(n4), .B1(n63), .A0N(RX_P_DATA[4]), .A1N(n4), .Y(n134)
         );
  INVX2M U128 ( .A(rx_sample[2]), .Y(n71) );
  INVX2M U129 ( .A(rx_sample[4]), .Y(n63) );
  INVX2M U130 ( .A(rx_sample[1]), .Y(n181) );
  INVX2M U131 ( .A(rx_sample[0]), .Y(n182) );
  INVX2M U132 ( .A(rx_sample[6]), .Y(n57) );
  INVX2M U133 ( .A(rx_sample[3]), .Y(n67) );
  INVX2M U134 ( .A(rx_sample[5]), .Y(n58) );
  INVX2M U189 ( .A(send_cnt), .Y(n190) );
  INVX2M U190 ( .A(rx_sample[7]), .Y(n53) );
  AO22X1M U191 ( .A0(n185), .A1(read_data_reg[0]), .B0(RdData[0]), .B1(n33), 
        .Y(n169) );
  AO22X1M U192 ( .A0(n185), .A1(read_data_reg[1]), .B0(RdData[1]), .B1(n33), 
        .Y(n168) );
  AO22X1M U193 ( .A0(n185), .A1(read_data_reg[2]), .B0(RdData[2]), .B1(n33), 
        .Y(n167) );
  AO22X1M U194 ( .A0(n185), .A1(read_data_reg[3]), .B0(RdData[3]), .B1(n33), 
        .Y(n166) );
  AO22X1M U195 ( .A0(n185), .A1(read_data_reg[4]), .B0(RdData[4]), .B1(n33), 
        .Y(n165) );
  AO22X1M U196 ( .A0(n185), .A1(read_data_reg[5]), .B0(RdData[5]), .B1(n33), 
        .Y(n164) );
  AO22X1M U197 ( .A0(n185), .A1(read_data_reg[6]), .B0(RdData[6]), .B1(n33), 
        .Y(n163) );
  AO22X1M U198 ( .A0(n185), .A1(read_data_reg[7]), .B0(RdData[7]), .B1(n33), 
        .Y(n162) );
  DLY1X1M U187 ( .A(test_se), .Y(n196) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
endmodule


module SYS_TOP ( RST_N, UART_CLK, REF_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error, SI, SE, scan_clk, scan_rst, test_mode, SO );
  input [4:0] SI;
  output [4:0] SO;
  input RST_N, UART_CLK, REF_CLK, UART_RX_IN, SE, scan_clk, scan_rst,
         test_mode;
  output UART_TX_O, parity_error, framing_error;
  wire   N0, REF_CLK_mux, UART_CLK_mux, TX_CLK_mux, TX_CLK, RX_CLK_mux, RX_CLK,
         ALU_CLK_mux, ALU_CLK, RST_N_mux, SYNC_REF_RST_mux, SYNC_REF_RST,
         SYNC_UART_RST_mux, SYNC_UART_RST, UART_RX_V_OUT, UART_RX_V_SYNC,
         UART_TX_VLD, UART_TX_Busy_PULSE, FIFO_FULL, UART_TX_EMPTY,
         UART_TX_Busy, CLKG_EN, RF_WrEn, RF_RdEn, RF_RdData_VLD, ALU_EN,
         ALU_OUT_VLD, n1, n2, n3, n4, n6, n7, n8, n13, n14, n17, n20, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37;
  wire   [7:0] UART_RX_OUT;
  wire   [7:0] UART_RX_SYNC;
  wire   [7:0] UART_TX_IN;
  wire   [7:0] UART_TX_SYNC;
  wire   [7:0] DIV_RATIO;
  wire   [7:0] UART_Config;
  wire   [7:0] DIV_RATIO_RX;
  wire   [3:0] RF_Address;
  wire   [7:0] RF_WrData;
  wire   [7:0] RF_RdData;
  wire   [7:0] Operand_A;
  wire   [7:0] Operand_B;
  wire   [3:0] ALU_FUN;
  wire   [15:0] ALU_OUT;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3;
  assign N0 = test_mode;

  TLATNTSCAX2M u_icg ( .E(CLKG_EN), .SE(1'b0), .CK(REF_CLK_mux), .ECK(ALU_CLK)
         );
  INVX2M U11 ( .A(UART_TX_EMPTY), .Y(n1) );
  BUFX2M U12 ( .A(RF_Address[1]), .Y(n4) );
  BUFX2M U13 ( .A(RF_Address[0]), .Y(n3) );
  MX2X2M U14 ( .A(SYNC_REF_RST), .B(scan_rst), .S0(n2), .Y(SYNC_REF_RST_mux)
         );
  MX2X2M U15 ( .A(RST_N), .B(scan_rst), .S0(n2), .Y(RST_N_mux) );
  MX2X2M U16 ( .A(SYNC_UART_RST), .B(scan_rst), .S0(n2), .Y(SYNC_UART_RST_mux)
         );
  BUFX2M U17 ( .A(N0), .Y(n2) );
  MX2X6M U18 ( .A(REF_CLK), .B(scan_clk), .S0(n2), .Y(REF_CLK_mux) );
  MX2X2M U19 ( .A(ALU_CLK), .B(scan_clk), .S0(n2), .Y(ALU_CLK_mux) );
  MX2X2M U20 ( .A(TX_CLK), .B(scan_clk), .S0(n2), .Y(TX_CLK_mux) );
  MX2X2M U21 ( .A(RX_CLK), .B(scan_clk), .S0(n2), .Y(RX_CLK_mux) );
  MX2X2M U22 ( .A(UART_CLK), .B(scan_clk), .S0(n2), .Y(UART_CLK_mux) );
  DLY1X1M U29 ( .A(n26), .Y(n23) );
  DLY1X1M U30 ( .A(n37), .Y(n24) );
  INVXLM U31 ( .A(n36), .Y(n25) );
  INVXLM U32 ( .A(n25), .Y(n26) );
  INVXLM U33 ( .A(n25), .Y(n27) );
  INVXLM U34 ( .A(n25), .Y(n28) );
  DLY1X1M U35 ( .A(n31), .Y(n29) );
  INVXLM U36 ( .A(n35), .Y(n30) );
  INVXLM U37 ( .A(n30), .Y(n31) );
  INVXLM U38 ( .A(n30), .Y(n32) );
  INVXLM U39 ( .A(SE), .Y(n33) );
  INVXLM U40 ( .A(n33), .Y(n34) );
  INVXLM U41 ( .A(n33), .Y(n35) );
  INVXLM U42 ( .A(n33), .Y(n36) );
  INVXLM U43 ( .A(n33), .Y(n37) );
  RST_SYNC_NUM_STAGES2_test_0 rst_sync1 ( .RST(RST_N_mux), .CLK(REF_CLK_mux), 
        .SYNC_RST(SYNC_REF_RST), .test_si(n8), .test_se(n28) );
  RST_SYNC_NUM_STAGES2_test_1 rst_sync2 ( .RST(RST_N_mux), .CLK(UART_CLK_mux), 
        .SYNC_RST(SYNC_UART_RST), .test_si(SYNC_REF_RST), .test_se(n34) );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8_test_1 data_sync ( .unsync_bus(UART_RX_OUT), 
        .bus_enable(UART_RX_V_OUT), .CLK(REF_CLK_mux), .RST(SYNC_REF_RST_mux), 
        .sync_bus(UART_RX_SYNC), .enable_pulse(UART_RX_V_SYNC), .test_si(n17), 
        .test_se(n32) );
  ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4_test_1 fifo ( .W_INC(
        UART_TX_VLD), .R_INC(UART_TX_Busy_PULSE), .W_CLK(REF_CLK_mux), .R_CLK(
        TX_CLK_mux), .W_RST(SYNC_REF_RST_mux), .R_RST(SYNC_UART_RST_mux), 
        .WR_DATA(UART_TX_IN), .RD_DATA(UART_TX_SYNC), .FULL(FIFO_FULL), 
        .EMPTY(UART_TX_EMPTY), .test_si2(SI[2]), .test_si1(UART_RX_SYNC[7]), 
        .test_so2(n14), .test_so1(SO[3]), .test_se(SE) );
  PULSE_GEN_test_1 pulse_gen ( .CLK(TX_CLK_mux), .RST(SYNC_UART_RST_mux), 
        .LVL_SIG(UART_TX_Busy), .PULSE_SIG(UART_TX_Busy_PULSE), .test_si(n14), 
        .test_so(n13), .test_se(n32) );
  CLK_Divider_DIV_RATIO_WIDTH8_test_1 tx_clk_div ( .i_div_ratio(DIV_RATIO), 
        .i_ref_clk(UART_CLK_mux), .i_rst_n(SYNC_UART_RST_mux), .i_clk_en(1'b1), 
        .o_div_clk(TX_CLK), .test_si(n7), .test_so(n6), .test_se(n27) );
  MUX_CLKDIV_DIV_RATIO_WIDTH8 mux ( .prescale(UART_Config[7:2]), 
        .mux_div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, DIV_RATIO_RX[3:0]})
         );
  CLK_Divider_DIV_RATIO_WIDTH8_test_0 rx_clk_div ( .i_div_ratio({1'b0, 1'b0, 
        1'b0, 1'b0, DIV_RATIO_RX[3:0]}), .i_ref_clk(UART_CLK_mux), .i_rst_n(
        SYNC_UART_RST_mux), .i_clk_en(1'b1), .o_div_clk(RX_CLK), .test_si(
        SYNC_UART_RST), .test_so(n7), .test_se(n35) );
  UART_TOP_DATA_WIDTH8_test_1 uart ( .TX_CLK(TX_CLK_mux), .TX_IN_V(n1), 
        .TX_IN_P(UART_TX_SYNC), .RST(SYNC_UART_RST_mux), .RX_CLK(RX_CLK_mux), 
        .prescale(UART_Config[7:2]), .RX_IN_S(UART_RX_IN), .PAR_EN(
        UART_Config[0]), .PAR_TYPE(UART_Config[1]), .TX_OUT_S(UART_TX_O), 
        .TX_OUT_V(UART_TX_Busy), .RX_OUT_P(UART_RX_OUT), .RX_OUT_V(
        UART_RX_V_OUT), .parity_error(parity_error), .framing_error(SO[0]), 
        .test_si(n6), .test_se(n29) );
  Regfile_8x16_DATA_WIDTH8_ADDR_WIDTH4_test_1 regfile ( .WrEn(RF_WrEn), .RdEn(
        RF_RdEn), .CLK(REF_CLK_mux), .RST(SYNC_REF_RST_mux), .WrData(RF_WrData), .Address({RF_Address[3:2], n4, n3}), .RdData_Valid(RF_RdData_VLD), .RdData(
        RF_RdData), .Reg0(Operand_A), .Reg1(Operand_B), .Reg2(UART_Config), 
        .Reg3(DIV_RATIO), .test_si3(SI[0]), .test_si2(SI[1]), .test_si1(n13), 
        .test_so3(n8), .test_so2(SO[1]), .test_so1(SO[2]), .test_se(SE) );
  ALU_TOP_IN_DATA_WIDTH8_ARITHMETIC_WIDTH16_LOGIC_WIDTH8_SHIFT_WIDTH8_CMP_WIDTH2_test_1 alu ( 
        .A(Operand_A), .B(Operand_B), .ALU_FUN(ALU_FUN), .ALU_EN(ALU_EN), 
        .CLK(ALU_CLK_mux), .RST(SYNC_REF_RST_mux), .ALU_OUT(ALU_OUT), 
        .OUT_VALID(ALU_OUT_VLD), .test_si(SI[4]), .test_so(n20), .test_se(n23)
         );
  SYS_CTRL_DATA_WIDTH8_ALU_OUT_WIDTH16_test_1 cntrl ( .CLK(REF_CLK_mux), .RST(
        SYNC_REF_RST_mux), .ALU_OUT(ALU_OUT), .OUT_VALID(ALU_OUT_VLD), 
        .RdData(RF_RdData), .RdData_Valid(RF_RdData_VLD), .RX_P_DATA(
        UART_RX_SYNC), .RX_D_VLD(UART_RX_V_SYNC), .FIFO_FULL(FIFO_FULL), 
        .ALU_FUN(ALU_FUN), .ALU_EN(ALU_EN), .CLK_EN(CLKG_EN), .Address(
        RF_Address), .WrEn(RF_WrEn), .RdEn(RF_RdEn), .WrData(RF_WrData), 
        .TX_P_DATA(UART_TX_IN), .TX_D_VLD(UART_TX_VLD), .test_si2(SI[3]), 
        .test_si1(n20), .test_so2(n17), .test_so1(SO[4]), .test_se(n24) );
  BUFX2M U28 ( .A(SO[0]), .Y(framing_error) );
endmodule

