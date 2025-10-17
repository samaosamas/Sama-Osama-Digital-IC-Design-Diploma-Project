/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Sun Sep 28 19:44:53 2025
/////////////////////////////////////////////////////////////


module RST_SYNC_NUM_STAGES2_0 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \SYNC_RST_reg[0] ;

  DFFRQX2M \SYNC_RST_reg_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(
        \SYNC_RST_reg[0] ) );
  DFFRQX1M \SYNC_RST_reg_reg[1]  ( .D(\SYNC_RST_reg[0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC_RST) );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \SYNC_RST_reg[0] ;

  DFFRQX2M \SYNC_RST_reg_reg[1]  ( .D(\SYNC_RST_reg[0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC_RST) );
  DFFRQX2M \SYNC_RST_reg_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(
        \SYNC_RST_reg[0] ) );
endmodule


module DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 ( unsync_bus, bus_enable, CLK, RST, 
        sync_bus, enable_pulse );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST;
  output enable_pulse;
  wire   enable_flop, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [1:0] multisync_flop;

  DFFRQX2M \multisync_flop_reg[0]  ( .D(bus_enable), .CK(CLK), .RN(RST), .Q(
        multisync_flop[0]) );
  DFFRQX1M \multisync_flop_reg[1]  ( .D(multisync_flop[0]), .CK(CLK), .RN(RST), 
        .Q(multisync_flop[1]) );
  DFFRQX1M enable_flop_reg ( .D(multisync_flop[1]), .CK(CLK), .RN(RST), .Q(
        enable_flop) );
  DFFRQX1M enable_pulse_reg ( .D(n10), .CK(CLK), .RN(RST), .Q(enable_pulse) );
  DFFRQX1M \sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(RST), .Q(sync_bus[7]) );
  DFFRQX1M \sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(RST), .Q(sync_bus[6]) );
  DFFRQX1M \sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(RST), .Q(sync_bus[5]) );
  DFFRQX1M \sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(RST), .Q(sync_bus[4]) );
  DFFRQX1M \sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(RST), .Q(sync_bus[3]) );
  DFFRQX1M \sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  DFFRQX1M \sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  DFFRQX1M \sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  INVX2M U3 ( .A(n1), .Y(n10) );
  NAND2BX2M U4 ( .AN(enable_flop), .B(multisync_flop[1]), .Y(n1) );
  AO22X1M U5 ( .A0(unsync_bus[0]), .A1(n10), .B0(sync_bus[0]), .B1(n1), .Y(n2)
         );
  AO22X1M U6 ( .A0(unsync_bus[1]), .A1(n10), .B0(sync_bus[1]), .B1(n1), .Y(n3)
         );
  AO22X1M U7 ( .A0(unsync_bus[2]), .A1(n10), .B0(sync_bus[2]), .B1(n1), .Y(n4)
         );
  AO22X1M U8 ( .A0(unsync_bus[3]), .A1(n10), .B0(sync_bus[3]), .B1(n1), .Y(n5)
         );
  AO22X1M U9 ( .A0(unsync_bus[4]), .A1(n10), .B0(sync_bus[4]), .B1(n1), .Y(n6)
         );
  AO22X1M U10 ( .A0(unsync_bus[5]), .A1(n10), .B0(sync_bus[5]), .B1(n1), .Y(n7) );
  AO22X1M U11 ( .A0(unsync_bus[6]), .A1(n10), .B0(sync_bus[6]), .B1(n1), .Y(n8) );
  AO22X1M U12 ( .A0(unsync_bus[7]), .A1(n10), .B0(sync_bus[7]), .B1(n1), .Y(n9) );
endmodule


module FIFO_MEM_CNTRL_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4 ( WR_DATA, WR_ADDR, 
        RD_ADDR, W_CLK, W_INC, W_RST, FULL, RD_DATA );
  input [7:0] WR_DATA;
  input [2:0] WR_ADDR;
  input [2:0] RD_ADDR;
  output [7:0] RD_DATA;
  input W_CLK, W_INC, W_RST, FULL;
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
         \MEM[7][4] , \MEM[7][3] , \MEM[7][2] , \MEM[7][1] , \MEM[7][0] , n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114;
  assign N10 = RD_ADDR[0];
  assign N11 = RD_ADDR[1];
  assign N12 = RD_ADDR[2];

  DFFRQX2M \MEM_reg[1][7]  ( .D(n77), .CK(W_CLK), .RN(n100), .Q(\MEM[1][7] )
         );
  DFFRQX2M \MEM_reg[1][6]  ( .D(n76), .CK(W_CLK), .RN(n100), .Q(\MEM[1][6] )
         );
  DFFRQX2M \MEM_reg[1][5]  ( .D(n75), .CK(W_CLK), .RN(n100), .Q(\MEM[1][5] )
         );
  DFFRQX2M \MEM_reg[1][4]  ( .D(n74), .CK(W_CLK), .RN(n100), .Q(\MEM[1][4] )
         );
  DFFRQX2M \MEM_reg[1][3]  ( .D(n73), .CK(W_CLK), .RN(n100), .Q(\MEM[1][3] )
         );
  DFFRQX2M \MEM_reg[1][2]  ( .D(n72), .CK(W_CLK), .RN(n101), .Q(\MEM[1][2] )
         );
  DFFRQX2M \MEM_reg[1][1]  ( .D(n71), .CK(W_CLK), .RN(n101), .Q(\MEM[1][1] )
         );
  DFFRQX2M \MEM_reg[1][0]  ( .D(n70), .CK(W_CLK), .RN(n101), .Q(\MEM[1][0] )
         );
  DFFRQX2M \MEM_reg[5][7]  ( .D(n45), .CK(W_CLK), .RN(n103), .Q(\MEM[5][7] )
         );
  DFFRQX2M \MEM_reg[5][6]  ( .D(n44), .CK(W_CLK), .RN(n103), .Q(\MEM[5][6] )
         );
  DFFRQX2M \MEM_reg[5][5]  ( .D(n43), .CK(W_CLK), .RN(n103), .Q(\MEM[5][5] )
         );
  DFFRQX2M \MEM_reg[5][4]  ( .D(n42), .CK(W_CLK), .RN(n103), .Q(\MEM[5][4] )
         );
  DFFRQX2M \MEM_reg[5][3]  ( .D(n41), .CK(W_CLK), .RN(n103), .Q(\MEM[5][3] )
         );
  DFFRQX2M \MEM_reg[5][2]  ( .D(n40), .CK(W_CLK), .RN(n103), .Q(\MEM[5][2] )
         );
  DFFRQX2M \MEM_reg[5][1]  ( .D(n39), .CK(W_CLK), .RN(n103), .Q(\MEM[5][1] )
         );
  DFFRQX2M \MEM_reg[5][0]  ( .D(n38), .CK(W_CLK), .RN(n103), .Q(\MEM[5][0] )
         );
  DFFRQX2M \MEM_reg[3][7]  ( .D(n61), .CK(W_CLK), .RN(n101), .Q(\MEM[3][7] )
         );
  DFFRQX2M \MEM_reg[3][6]  ( .D(n60), .CK(W_CLK), .RN(n101), .Q(\MEM[3][6] )
         );
  DFFRQX2M \MEM_reg[3][5]  ( .D(n59), .CK(W_CLK), .RN(n102), .Q(\MEM[3][5] )
         );
  DFFRQX2M \MEM_reg[3][4]  ( .D(n58), .CK(W_CLK), .RN(n102), .Q(\MEM[3][4] )
         );
  DFFRQX2M \MEM_reg[3][3]  ( .D(n57), .CK(W_CLK), .RN(n102), .Q(\MEM[3][3] )
         );
  DFFRQX2M \MEM_reg[3][2]  ( .D(n56), .CK(W_CLK), .RN(n102), .Q(\MEM[3][2] )
         );
  DFFRQX2M \MEM_reg[3][1]  ( .D(n55), .CK(W_CLK), .RN(n102), .Q(\MEM[3][1] )
         );
  DFFRQX2M \MEM_reg[3][0]  ( .D(n54), .CK(W_CLK), .RN(n102), .Q(\MEM[3][0] )
         );
  DFFRQX2M \MEM_reg[7][7]  ( .D(n29), .CK(W_CLK), .RN(n104), .Q(\MEM[7][7] )
         );
  DFFRQX2M \MEM_reg[7][6]  ( .D(n28), .CK(W_CLK), .RN(n104), .Q(\MEM[7][6] )
         );
  DFFRQX2M \MEM_reg[7][5]  ( .D(n27), .CK(W_CLK), .RN(n104), .Q(\MEM[7][5] )
         );
  DFFRQX2M \MEM_reg[7][4]  ( .D(n26), .CK(W_CLK), .RN(n104), .Q(\MEM[7][4] )
         );
  DFFRQX2M \MEM_reg[7][3]  ( .D(n25), .CK(W_CLK), .RN(n104), .Q(\MEM[7][3] )
         );
  DFFRQX2M \MEM_reg[7][2]  ( .D(n24), .CK(W_CLK), .RN(n104), .Q(\MEM[7][2] )
         );
  DFFRQX2M \MEM_reg[7][1]  ( .D(n23), .CK(W_CLK), .RN(n104), .Q(\MEM[7][1] )
         );
  DFFRQX2M \MEM_reg[7][0]  ( .D(n22), .CK(W_CLK), .RN(n104), .Q(\MEM[7][0] )
         );
  DFFRQX2M \MEM_reg[2][7]  ( .D(n69), .CK(W_CLK), .RN(n101), .Q(\MEM[2][7] )
         );
  DFFRQX2M \MEM_reg[2][6]  ( .D(n68), .CK(W_CLK), .RN(n101), .Q(\MEM[2][6] )
         );
  DFFRQX2M \MEM_reg[2][5]  ( .D(n67), .CK(W_CLK), .RN(n101), .Q(\MEM[2][5] )
         );
  DFFRQX2M \MEM_reg[2][4]  ( .D(n66), .CK(W_CLK), .RN(n101), .Q(\MEM[2][4] )
         );
  DFFRQX2M \MEM_reg[2][3]  ( .D(n65), .CK(W_CLK), .RN(n101), .Q(\MEM[2][3] )
         );
  DFFRQX2M \MEM_reg[2][2]  ( .D(n64), .CK(W_CLK), .RN(n101), .Q(\MEM[2][2] )
         );
  DFFRQX2M \MEM_reg[2][1]  ( .D(n63), .CK(W_CLK), .RN(n101), .Q(\MEM[2][1] )
         );
  DFFRQX2M \MEM_reg[2][0]  ( .D(n62), .CK(W_CLK), .RN(n101), .Q(\MEM[2][0] )
         );
  DFFRQX2M \MEM_reg[6][7]  ( .D(n37), .CK(W_CLK), .RN(n103), .Q(\MEM[6][7] )
         );
  DFFRQX2M \MEM_reg[6][6]  ( .D(n36), .CK(W_CLK), .RN(n103), .Q(\MEM[6][6] )
         );
  DFFRQX2M \MEM_reg[6][5]  ( .D(n35), .CK(W_CLK), .RN(n103), .Q(\MEM[6][5] )
         );
  DFFRQX2M \MEM_reg[6][4]  ( .D(n34), .CK(W_CLK), .RN(n103), .Q(\MEM[6][4] )
         );
  DFFRQX2M \MEM_reg[6][3]  ( .D(n33), .CK(W_CLK), .RN(n104), .Q(\MEM[6][3] )
         );
  DFFRQX2M \MEM_reg[6][2]  ( .D(n32), .CK(W_CLK), .RN(n104), .Q(\MEM[6][2] )
         );
  DFFRQX2M \MEM_reg[6][1]  ( .D(n31), .CK(W_CLK), .RN(n104), .Q(\MEM[6][1] )
         );
  DFFRQX2M \MEM_reg[6][0]  ( .D(n30), .CK(W_CLK), .RN(n104), .Q(\MEM[6][0] )
         );
  DFFRQX2M \MEM_reg[0][7]  ( .D(n85), .CK(W_CLK), .RN(n100), .Q(\MEM[0][7] )
         );
  DFFRQX2M \MEM_reg[0][6]  ( .D(n84), .CK(W_CLK), .RN(n100), .Q(\MEM[0][6] )
         );
  DFFRQX2M \MEM_reg[0][5]  ( .D(n83), .CK(W_CLK), .RN(n100), .Q(\MEM[0][5] )
         );
  DFFRQX2M \MEM_reg[0][4]  ( .D(n82), .CK(W_CLK), .RN(n100), .Q(\MEM[0][4] )
         );
  DFFRQX2M \MEM_reg[0][3]  ( .D(n81), .CK(W_CLK), .RN(n100), .Q(\MEM[0][3] )
         );
  DFFRQX2M \MEM_reg[0][2]  ( .D(n80), .CK(W_CLK), .RN(n100), .Q(\MEM[0][2] )
         );
  DFFRQX2M \MEM_reg[0][1]  ( .D(n79), .CK(W_CLK), .RN(n100), .Q(\MEM[0][1] )
         );
  DFFRQX2M \MEM_reg[0][0]  ( .D(n78), .CK(W_CLK), .RN(n100), .Q(\MEM[0][0] )
         );
  DFFRQX2M \MEM_reg[4][7]  ( .D(n53), .CK(W_CLK), .RN(n102), .Q(\MEM[4][7] )
         );
  DFFRQX2M \MEM_reg[4][6]  ( .D(n52), .CK(W_CLK), .RN(n102), .Q(\MEM[4][6] )
         );
  DFFRQX2M \MEM_reg[4][5]  ( .D(n51), .CK(W_CLK), .RN(n102), .Q(\MEM[4][5] )
         );
  DFFRQX2M \MEM_reg[4][4]  ( .D(n50), .CK(W_CLK), .RN(n102), .Q(\MEM[4][4] )
         );
  DFFRQX2M \MEM_reg[4][3]  ( .D(n49), .CK(W_CLK), .RN(n102), .Q(\MEM[4][3] )
         );
  DFFRQX2M \MEM_reg[4][2]  ( .D(n48), .CK(W_CLK), .RN(n102), .Q(\MEM[4][2] )
         );
  DFFRQX2M \MEM_reg[4][1]  ( .D(n47), .CK(W_CLK), .RN(n102), .Q(\MEM[4][1] )
         );
  DFFRQX2M \MEM_reg[4][0]  ( .D(n46), .CK(W_CLK), .RN(n103), .Q(\MEM[4][0] )
         );
  BUFX2M U2 ( .A(n19), .Y(n94) );
  BUFX2M U3 ( .A(n20), .Y(n93) );
  BUFX2M U4 ( .A(n17), .Y(n95) );
  BUFX2M U5 ( .A(n13), .Y(n97) );
  BUFX2M U6 ( .A(n14), .Y(n96) );
  BUFX2M U7 ( .A(n98), .Y(n102) );
  BUFX2M U8 ( .A(n98), .Y(n101) );
  BUFX2M U9 ( .A(n98), .Y(n100) );
  BUFX2M U10 ( .A(n99), .Y(n103) );
  BUFX2M U11 ( .A(n99), .Y(n104) );
  BUFX2M U12 ( .A(W_RST), .Y(n98) );
  BUFX2M U13 ( .A(W_RST), .Y(n99) );
  NAND3X2M U14 ( .A(n105), .B(n106), .C(n12), .Y(n15) );
  NAND3X2M U15 ( .A(n105), .B(n106), .C(n18), .Y(n21) );
  NAND3X2M U16 ( .A(WR_ADDR[0]), .B(n12), .C(WR_ADDR[1]), .Y(n11) );
  NOR2BX2M U17 ( .AN(n16), .B(WR_ADDR[2]), .Y(n18) );
  OAI2BB2X1M U18 ( .B0(n11), .B1(n114), .A0N(\MEM[7][0] ), .A1N(n11), .Y(n22)
         );
  OAI2BB2X1M U19 ( .B0(n11), .B1(n113), .A0N(\MEM[7][1] ), .A1N(n11), .Y(n23)
         );
  OAI2BB2X1M U20 ( .B0(n11), .B1(n112), .A0N(\MEM[7][2] ), .A1N(n11), .Y(n24)
         );
  OAI2BB2X1M U21 ( .B0(n11), .B1(n111), .A0N(\MEM[7][3] ), .A1N(n11), .Y(n25)
         );
  OAI2BB2X1M U22 ( .B0(n11), .B1(n110), .A0N(\MEM[7][4] ), .A1N(n11), .Y(n26)
         );
  OAI2BB2X1M U23 ( .B0(n11), .B1(n109), .A0N(\MEM[7][5] ), .A1N(n11), .Y(n27)
         );
  OAI2BB2X1M U24 ( .B0(n11), .B1(n108), .A0N(\MEM[7][6] ), .A1N(n11), .Y(n28)
         );
  OAI2BB2X1M U25 ( .B0(n11), .B1(n107), .A0N(\MEM[7][7] ), .A1N(n11), .Y(n29)
         );
  OAI2BB2X1M U26 ( .B0(n114), .B1(n21), .A0N(\MEM[0][0] ), .A1N(n21), .Y(n78)
         );
  OAI2BB2X1M U27 ( .B0(n113), .B1(n21), .A0N(\MEM[0][1] ), .A1N(n21), .Y(n79)
         );
  OAI2BB2X1M U28 ( .B0(n112), .B1(n21), .A0N(\MEM[0][2] ), .A1N(n21), .Y(n80)
         );
  OAI2BB2X1M U29 ( .B0(n111), .B1(n21), .A0N(\MEM[0][3] ), .A1N(n21), .Y(n81)
         );
  OAI2BB2X1M U30 ( .B0(n110), .B1(n21), .A0N(\MEM[0][4] ), .A1N(n21), .Y(n82)
         );
  OAI2BB2X1M U31 ( .B0(n109), .B1(n21), .A0N(\MEM[0][5] ), .A1N(n21), .Y(n83)
         );
  OAI2BB2X1M U32 ( .B0(n108), .B1(n21), .A0N(\MEM[0][6] ), .A1N(n21), .Y(n84)
         );
  OAI2BB2X1M U33 ( .B0(n107), .B1(n21), .A0N(\MEM[0][7] ), .A1N(n21), .Y(n85)
         );
  OAI2BB2X1M U34 ( .B0(n114), .B1(n15), .A0N(\MEM[4][0] ), .A1N(n15), .Y(n46)
         );
  OAI2BB2X1M U35 ( .B0(n113), .B1(n15), .A0N(\MEM[4][1] ), .A1N(n15), .Y(n47)
         );
  OAI2BB2X1M U36 ( .B0(n112), .B1(n15), .A0N(\MEM[4][2] ), .A1N(n15), .Y(n48)
         );
  OAI2BB2X1M U37 ( .B0(n111), .B1(n15), .A0N(\MEM[4][3] ), .A1N(n15), .Y(n49)
         );
  OAI2BB2X1M U38 ( .B0(n110), .B1(n15), .A0N(\MEM[4][4] ), .A1N(n15), .Y(n50)
         );
  OAI2BB2X1M U39 ( .B0(n109), .B1(n15), .A0N(\MEM[4][5] ), .A1N(n15), .Y(n51)
         );
  OAI2BB2X1M U40 ( .B0(n108), .B1(n15), .A0N(\MEM[4][6] ), .A1N(n15), .Y(n52)
         );
  OAI2BB2X1M U41 ( .B0(n107), .B1(n15), .A0N(\MEM[4][7] ), .A1N(n15), .Y(n53)
         );
  OAI2BB2X1M U42 ( .B0(n114), .B1(n97), .A0N(\MEM[6][0] ), .A1N(n97), .Y(n30)
         );
  OAI2BB2X1M U43 ( .B0(n113), .B1(n97), .A0N(\MEM[6][1] ), .A1N(n97), .Y(n31)
         );
  OAI2BB2X1M U44 ( .B0(n112), .B1(n97), .A0N(\MEM[6][2] ), .A1N(n97), .Y(n32)
         );
  OAI2BB2X1M U45 ( .B0(n111), .B1(n97), .A0N(\MEM[6][3] ), .A1N(n97), .Y(n33)
         );
  OAI2BB2X1M U46 ( .B0(n110), .B1(n97), .A0N(\MEM[6][4] ), .A1N(n97), .Y(n34)
         );
  OAI2BB2X1M U47 ( .B0(n109), .B1(n97), .A0N(\MEM[6][5] ), .A1N(n97), .Y(n35)
         );
  OAI2BB2X1M U48 ( .B0(n108), .B1(n97), .A0N(\MEM[6][6] ), .A1N(n97), .Y(n36)
         );
  OAI2BB2X1M U49 ( .B0(n107), .B1(n97), .A0N(\MEM[6][7] ), .A1N(n97), .Y(n37)
         );
  OAI2BB2X1M U50 ( .B0(n114), .B1(n96), .A0N(\MEM[5][0] ), .A1N(n96), .Y(n38)
         );
  OAI2BB2X1M U51 ( .B0(n113), .B1(n96), .A0N(\MEM[5][1] ), .A1N(n96), .Y(n39)
         );
  OAI2BB2X1M U52 ( .B0(n112), .B1(n96), .A0N(\MEM[5][2] ), .A1N(n96), .Y(n40)
         );
  OAI2BB2X1M U53 ( .B0(n111), .B1(n96), .A0N(\MEM[5][3] ), .A1N(n96), .Y(n41)
         );
  OAI2BB2X1M U54 ( .B0(n110), .B1(n96), .A0N(\MEM[5][4] ), .A1N(n96), .Y(n42)
         );
  OAI2BB2X1M U55 ( .B0(n109), .B1(n96), .A0N(\MEM[5][5] ), .A1N(n96), .Y(n43)
         );
  OAI2BB2X1M U56 ( .B0(n108), .B1(n96), .A0N(\MEM[5][6] ), .A1N(n96), .Y(n44)
         );
  OAI2BB2X1M U57 ( .B0(n107), .B1(n96), .A0N(\MEM[5][7] ), .A1N(n96), .Y(n45)
         );
  OAI2BB2X1M U58 ( .B0(n114), .B1(n95), .A0N(\MEM[3][0] ), .A1N(n95), .Y(n54)
         );
  OAI2BB2X1M U59 ( .B0(n113), .B1(n95), .A0N(\MEM[3][1] ), .A1N(n95), .Y(n55)
         );
  OAI2BB2X1M U60 ( .B0(n112), .B1(n95), .A0N(\MEM[3][2] ), .A1N(n95), .Y(n56)
         );
  OAI2BB2X1M U61 ( .B0(n111), .B1(n95), .A0N(\MEM[3][3] ), .A1N(n95), .Y(n57)
         );
  OAI2BB2X1M U62 ( .B0(n110), .B1(n95), .A0N(\MEM[3][4] ), .A1N(n95), .Y(n58)
         );
  OAI2BB2X1M U63 ( .B0(n109), .B1(n95), .A0N(\MEM[3][5] ), .A1N(n95), .Y(n59)
         );
  OAI2BB2X1M U64 ( .B0(n108), .B1(n95), .A0N(\MEM[3][6] ), .A1N(n95), .Y(n60)
         );
  OAI2BB2X1M U65 ( .B0(n107), .B1(n95), .A0N(\MEM[3][7] ), .A1N(n95), .Y(n61)
         );
  OAI2BB2X1M U66 ( .B0(n114), .B1(n94), .A0N(\MEM[2][0] ), .A1N(n94), .Y(n62)
         );
  OAI2BB2X1M U67 ( .B0(n113), .B1(n94), .A0N(\MEM[2][1] ), .A1N(n94), .Y(n63)
         );
  OAI2BB2X1M U68 ( .B0(n112), .B1(n94), .A0N(\MEM[2][2] ), .A1N(n94), .Y(n64)
         );
  OAI2BB2X1M U69 ( .B0(n111), .B1(n94), .A0N(\MEM[2][3] ), .A1N(n94), .Y(n65)
         );
  OAI2BB2X1M U70 ( .B0(n110), .B1(n94), .A0N(\MEM[2][4] ), .A1N(n94), .Y(n66)
         );
  OAI2BB2X1M U71 ( .B0(n109), .B1(n94), .A0N(\MEM[2][5] ), .A1N(n94), .Y(n67)
         );
  OAI2BB2X1M U72 ( .B0(n108), .B1(n94), .A0N(\MEM[2][6] ), .A1N(n94), .Y(n68)
         );
  OAI2BB2X1M U73 ( .B0(n107), .B1(n94), .A0N(\MEM[2][7] ), .A1N(n94), .Y(n69)
         );
  OAI2BB2X1M U74 ( .B0(n114), .B1(n93), .A0N(\MEM[1][0] ), .A1N(n93), .Y(n70)
         );
  OAI2BB2X1M U75 ( .B0(n113), .B1(n93), .A0N(\MEM[1][1] ), .A1N(n93), .Y(n71)
         );
  OAI2BB2X1M U76 ( .B0(n112), .B1(n93), .A0N(\MEM[1][2] ), .A1N(n93), .Y(n72)
         );
  OAI2BB2X1M U77 ( .B0(n111), .B1(n93), .A0N(\MEM[1][3] ), .A1N(n93), .Y(n73)
         );
  OAI2BB2X1M U78 ( .B0(n110), .B1(n93), .A0N(\MEM[1][4] ), .A1N(n93), .Y(n74)
         );
  OAI2BB2X1M U79 ( .B0(n109), .B1(n93), .A0N(\MEM[1][5] ), .A1N(n93), .Y(n75)
         );
  OAI2BB2X1M U80 ( .B0(n108), .B1(n93), .A0N(\MEM[1][6] ), .A1N(n93), .Y(n76)
         );
  OAI2BB2X1M U81 ( .B0(n107), .B1(n93), .A0N(\MEM[1][7] ), .A1N(n93), .Y(n77)
         );
  NOR2BX2M U82 ( .AN(W_INC), .B(FULL), .Y(n16) );
  AND2X2M U83 ( .A(WR_ADDR[2]), .B(n16), .Y(n12) );
  NAND3X2M U84 ( .A(n12), .B(n105), .C(WR_ADDR[1]), .Y(n13) );
  NAND3X2M U85 ( .A(n12), .B(n106), .C(WR_ADDR[0]), .Y(n14) );
  NAND3X2M U86 ( .A(WR_ADDR[1]), .B(WR_ADDR[0]), .C(n18), .Y(n17) );
  NAND3X2M U87 ( .A(WR_ADDR[1]), .B(n105), .C(n18), .Y(n19) );
  NAND3X2M U88 ( .A(WR_ADDR[0]), .B(n106), .C(n18), .Y(n20) );
  INVX2M U89 ( .A(WR_ADDR[1]), .Y(n106) );
  INVX2M U90 ( .A(WR_ADDR[0]), .Y(n105) );
  INVX2M U91 ( .A(WR_DATA[0]), .Y(n114) );
  INVX2M U92 ( .A(WR_DATA[1]), .Y(n113) );
  INVX2M U93 ( .A(WR_DATA[2]), .Y(n112) );
  INVX2M U94 ( .A(WR_DATA[3]), .Y(n111) );
  INVX2M U95 ( .A(WR_DATA[4]), .Y(n110) );
  INVX2M U96 ( .A(WR_DATA[5]), .Y(n109) );
  INVX2M U97 ( .A(WR_DATA[6]), .Y(n108) );
  INVX2M U98 ( .A(WR_DATA[7]), .Y(n107) );
  BUFX4M U99 ( .A(N10), .Y(n92) );
  MX2X2M U100 ( .A(n2), .B(n1), .S0(N12), .Y(RD_DATA[0]) );
  MX4X1M U101 ( .A(\MEM[4][0] ), .B(\MEM[5][0] ), .C(\MEM[6][0] ), .D(
        \MEM[7][0] ), .S0(n92), .S1(N11), .Y(n1) );
  MX4X1M U102 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(n92), .S1(N11), .Y(n2) );
  MX2X2M U103 ( .A(n4), .B(n3), .S0(N12), .Y(RD_DATA[1]) );
  MX4X1M U104 ( .A(\MEM[4][1] ), .B(\MEM[5][1] ), .C(\MEM[6][1] ), .D(
        \MEM[7][1] ), .S0(n92), .S1(N11), .Y(n3) );
  MX4X1M U105 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(n92), .S1(N11), .Y(n4) );
  MX2X2M U106 ( .A(n6), .B(n5), .S0(N12), .Y(RD_DATA[2]) );
  MX4X1M U107 ( .A(\MEM[4][2] ), .B(\MEM[5][2] ), .C(\MEM[6][2] ), .D(
        \MEM[7][2] ), .S0(n92), .S1(N11), .Y(n5) );
  MX4X1M U108 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(n92), .S1(N11), .Y(n6) );
  MX2X2M U109 ( .A(n8), .B(n7), .S0(N12), .Y(RD_DATA[3]) );
  MX4X1M U110 ( .A(\MEM[4][3] ), .B(\MEM[5][3] ), .C(\MEM[6][3] ), .D(
        \MEM[7][3] ), .S0(n92), .S1(N11), .Y(n7) );
  MX4X1M U111 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(n92), .S1(N11), .Y(n8) );
  MX2X2M U112 ( .A(n10), .B(n9), .S0(N12), .Y(RD_DATA[4]) );
  MX4X1M U113 ( .A(\MEM[4][4] ), .B(\MEM[5][4] ), .C(\MEM[6][4] ), .D(
        \MEM[7][4] ), .S0(n92), .S1(N11), .Y(n9) );
  MX4X1M U114 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(n92), .S1(N11), .Y(n10) );
  MX2X2M U115 ( .A(n87), .B(n86), .S0(N12), .Y(RD_DATA[5]) );
  MX4X1M U116 ( .A(\MEM[4][5] ), .B(\MEM[5][5] ), .C(\MEM[6][5] ), .D(
        \MEM[7][5] ), .S0(n92), .S1(N11), .Y(n86) );
  MX4X1M U117 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(n92), .S1(N11), .Y(n87) );
  MX2X2M U118 ( .A(n89), .B(n88), .S0(N12), .Y(RD_DATA[6]) );
  MX4X1M U119 ( .A(\MEM[4][6] ), .B(\MEM[5][6] ), .C(\MEM[6][6] ), .D(
        \MEM[7][6] ), .S0(n92), .S1(N11), .Y(n88) );
  MX4X1M U120 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(n92), .S1(N11), .Y(n89) );
  MX2X2M U121 ( .A(n91), .B(n90), .S0(N12), .Y(RD_DATA[7]) );
  MX4X1M U122 ( .A(\MEM[4][7] ), .B(\MEM[5][7] ), .C(\MEM[6][7] ), .D(
        \MEM[7][7] ), .S0(n92), .S1(N11), .Y(n90) );
  MX4X1M U123 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(n92), .S1(N11), .Y(n91) );
endmodule


module FIFO_WR_PTR_WIDTH4 ( W_INC, W_RST, W_CLK, wq2_ptr, Wptr, WR_ADDR, FULL
 );
  input [3:0] wq2_ptr;
  output [3:0] Wptr;
  output [2:0] WR_ADDR;
  input W_INC, W_RST, W_CLK;
  output FULL;
  wire   n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19,
         n20, n21, n1, n2, n3, n4;

  DFFRQX2M \Wbin_reg[3]  ( .D(n18), .CK(W_CLK), .RN(W_RST), .Q(Wptr[3]) );
  DFFRQX2M \Wbin_reg[2]  ( .D(n19), .CK(W_CLK), .RN(W_RST), .Q(WR_ADDR[2]) );
  DFFRQX2M \Wbin_reg[0]  ( .D(n21), .CK(W_CLK), .RN(W_RST), .Q(WR_ADDR[0]) );
  DFFRQX2M \Wbin_reg[1]  ( .D(n20), .CK(W_CLK), .RN(W_RST), .Q(WR_ADDR[1]) );
  OAI221X1M U3 ( .A0(n9), .A1(n5), .B0(n2), .B1(n4), .C0(n7), .Y(n16) );
  INVX2M U4 ( .A(n9), .Y(n2) );
  INVX2M U5 ( .A(n11), .Y(FULL) );
  CLKXOR2X2M U6 ( .A(n9), .B(n3), .Y(n17) );
  OAI221X1M U7 ( .A0(n5), .A1(n1), .B0(n6), .B1(n4), .C0(n7), .Y(n18) );
  INVX2M U8 ( .A(n6), .Y(n1) );
  NOR2X2M U9 ( .A(n8), .B(n9), .Y(n6) );
  NAND2X2M U10 ( .A(n7), .B(n5), .Y(Wptr[2]) );
  NAND2X2M U11 ( .A(WR_ADDR[1]), .B(WR_ADDR[0]), .Y(n9) );
  XOR3XLM U12 ( .A(wq2_ptr[2]), .B(n17), .C(n16), .Y(n13) );
  NAND4X2M U13 ( .A(n12), .B(n13), .C(n14), .D(n15), .Y(n11) );
  XOR3XLM U14 ( .A(wq2_ptr[0]), .B(WR_ADDR[0]), .C(Wptr[0]), .Y(n15) );
  CLKXOR2X2M U15 ( .A(n16), .B(wq2_ptr[3]), .Y(n14) );
  XNOR3X2M U16 ( .A(wq2_ptr[1]), .B(Wptr[0]), .C(n17), .Y(n12) );
  NAND2X2M U17 ( .A(WR_ADDR[2]), .B(n4), .Y(n5) );
  NAND2X2M U18 ( .A(Wptr[3]), .B(n3), .Y(n7) );
  INVX2M U19 ( .A(WR_ADDR[2]), .Y(n3) );
  INVX2M U20 ( .A(Wptr[3]), .Y(n4) );
  CLKXOR2X2M U21 ( .A(WR_ADDR[0]), .B(WR_ADDR[1]), .Y(Wptr[0]) );
  XNOR2X2M U22 ( .A(WR_ADDR[0]), .B(n8), .Y(n21) );
  NAND2X2M U23 ( .A(W_INC), .B(n11), .Y(n8) );
  CLKXOR2X2M U24 ( .A(WR_ADDR[1]), .B(n10), .Y(n20) );
  NOR2BX2M U25 ( .AN(WR_ADDR[0]), .B(n8), .Y(n10) );
  CLKXOR2X2M U26 ( .A(WR_ADDR[2]), .B(n6), .Y(n19) );
  CLKXOR2X2M U27 ( .A(WR_ADDR[2]), .B(WR_ADDR[1]), .Y(Wptr[1]) );
endmodule


module FIFO_RD_PTR_WIDTH4 ( R_INC, R_RST, R_CLK, rq2_ptr, Rptr, RD_ADDR, EMPTY
 );
  input [3:0] rq2_ptr;
  output [3:0] Rptr;
  output [2:0] RD_ADDR;
  input R_INC, R_RST, R_CLK;
  output EMPTY;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  DFFRQX2M \Rbin_reg[3]  ( .D(n11), .CK(R_CLK), .RN(R_RST), .Q(Rptr[3]) );
  DFFRX1M \Rbin_reg[0]  ( .D(n14), .CK(R_CLK), .RN(R_RST), .Q(RD_ADDR[0]), 
        .QN(n1) );
  DFFRQX2M \Rbin_reg[2]  ( .D(n12), .CK(R_CLK), .RN(R_RST), .Q(RD_ADDR[2]) );
  DFFRQX2M \Rbin_reg[1]  ( .D(n13), .CK(R_CLK), .RN(R_RST), .Q(RD_ADDR[1]) );
  INVX2M U3 ( .A(n6), .Y(EMPTY) );
  XNOR2X2M U4 ( .A(Rptr[1]), .B(rq2_ptr[1]), .Y(n7) );
  NAND4X2M U5 ( .A(n7), .B(n8), .C(n9), .D(n10), .Y(n6) );
  XNOR2X2M U6 ( .A(Rptr[3]), .B(rq2_ptr[3]), .Y(n9) );
  XNOR2X2M U7 ( .A(Rptr[2]), .B(rq2_ptr[2]), .Y(n10) );
  XNOR2X2M U8 ( .A(Rptr[0]), .B(rq2_ptr[0]), .Y(n8) );
  CLKXOR2X2M U9 ( .A(RD_ADDR[1]), .B(RD_ADDR[2]), .Y(Rptr[1]) );
  XNOR2X2M U10 ( .A(n1), .B(RD_ADDR[1]), .Y(Rptr[0]) );
  NOR2X2M U11 ( .A(n5), .B(n1), .Y(n4) );
  XNOR2X2M U12 ( .A(RD_ADDR[2]), .B(n3), .Y(n12) );
  NAND2X2M U13 ( .A(n4), .B(RD_ADDR[1]), .Y(n3) );
  NAND2X2M U14 ( .A(R_INC), .B(n6), .Y(n5) );
  XNOR2X2M U15 ( .A(Rptr[3]), .B(n2), .Y(n11) );
  NAND2BX2M U16 ( .AN(n3), .B(RD_ADDR[2]), .Y(n2) );
  CLKXOR2X2M U17 ( .A(Rptr[3]), .B(RD_ADDR[2]), .Y(Rptr[2]) );
  CLKXOR2X2M U18 ( .A(RD_ADDR[1]), .B(n4), .Y(n13) );
  CLKXOR2X2M U19 ( .A(n1), .B(n5), .Y(n14) );
endmodule


module DF_SYNC_PTR_WIDTH4_0 ( in_ptr, CLK, RST, out_ptr );
  input [3:0] in_ptr;
  output [3:0] out_ptr;
  input CLK, RST;

  wire   [3:0] sync_ff1;
  wire   [3:0] sync_ff2;

  DFFRQX2M \sync_ff1_reg[2]  ( .D(in_ptr[2]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[2]) );
  DFFRQX2M \sync_ff1_reg[1]  ( .D(in_ptr[1]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[1]) );
  DFFRQX2M \sync_ff1_reg[0]  ( .D(in_ptr[0]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[0]) );
  DFFRQX2M \sync_ff1_reg[3]  ( .D(in_ptr[3]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[3]) );
  DFFRQX1M \sync_ff2_reg[3]  ( .D(sync_ff1[3]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[3]) );
  DFFRQX1M \sync_ff2_reg[2]  ( .D(sync_ff1[2]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[2]) );
  DFFRQX1M \sync_ff2_reg[1]  ( .D(sync_ff1[1]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[1]) );
  DFFRQX1M \sync_ff2_reg[0]  ( .D(sync_ff1[0]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[0]) );
  DFFRQX1M \out_ptr_reg[3]  ( .D(sync_ff2[3]), .CK(CLK), .RN(RST), .Q(
        out_ptr[3]) );
  DFFRQX1M \out_ptr_reg[2]  ( .D(sync_ff2[2]), .CK(CLK), .RN(RST), .Q(
        out_ptr[2]) );
  DFFRQX1M \out_ptr_reg[1]  ( .D(sync_ff2[1]), .CK(CLK), .RN(RST), .Q(
        out_ptr[1]) );
  DFFRQX1M \out_ptr_reg[0]  ( .D(sync_ff2[0]), .CK(CLK), .RN(RST), .Q(
        out_ptr[0]) );
endmodule


module DF_SYNC_PTR_WIDTH4_1 ( in_ptr, CLK, RST, out_ptr );
  input [3:0] in_ptr;
  output [3:0] out_ptr;
  input CLK, RST;

  wire   [3:0] sync_ff1;
  wire   [3:0] sync_ff2;

  DFFRQX2M \out_ptr_reg[3]  ( .D(sync_ff2[3]), .CK(CLK), .RN(RST), .Q(
        out_ptr[3]) );
  DFFRQX2M \out_ptr_reg[2]  ( .D(sync_ff2[2]), .CK(CLK), .RN(RST), .Q(
        out_ptr[2]) );
  DFFRQX2M \out_ptr_reg[1]  ( .D(sync_ff2[1]), .CK(CLK), .RN(RST), .Q(
        out_ptr[1]) );
  DFFRQX2M \out_ptr_reg[0]  ( .D(sync_ff2[0]), .CK(CLK), .RN(RST), .Q(
        out_ptr[0]) );
  DFFRQX2M \sync_ff1_reg[3]  ( .D(in_ptr[3]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[3]) );
  DFFRQX2M \sync_ff1_reg[2]  ( .D(in_ptr[2]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[2]) );
  DFFRQX2M \sync_ff1_reg[1]  ( .D(in_ptr[1]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[1]) );
  DFFRQX2M \sync_ff1_reg[0]  ( .D(in_ptr[0]), .CK(CLK), .RN(RST), .Q(
        sync_ff1[0]) );
  DFFRQX2M \sync_ff2_reg[3]  ( .D(sync_ff1[3]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[3]) );
  DFFRQX2M \sync_ff2_reg[2]  ( .D(sync_ff1[2]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[2]) );
  DFFRQX2M \sync_ff2_reg[1]  ( .D(sync_ff1[1]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[1]) );
  DFFRQX2M \sync_ff2_reg[0]  ( .D(sync_ff1[0]), .CK(CLK), .RN(RST), .Q(
        sync_ff2[0]) );
endmodule


module ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4 ( W_INC, R_INC, W_CLK, 
        R_CLK, W_RST, R_RST, WR_DATA, RD_DATA, FULL, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_INC, R_INC, W_CLK, R_CLK, W_RST, R_RST;
  output FULL, EMPTY;
  wire   n1, n2;
  wire   [2:0] WR_ADDR;
  wire   [2:0] RD_ADDR;
  wire   [3:0] wq2_ptr;
  wire   [3:0] Wptr;
  wire   [3:0] rq2_ptr;
  wire   [3:0] Rptr;

  FIFO_MEM_CNTRL_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4 MEMO ( .WR_DATA(WR_DATA), 
        .WR_ADDR(WR_ADDR), .RD_ADDR(RD_ADDR), .W_CLK(W_CLK), .W_INC(W_INC), 
        .W_RST(n1), .FULL(FULL), .RD_DATA(RD_DATA) );
  FIFO_WR_PTR_WIDTH4 Write ( .W_INC(W_INC), .W_RST(n1), .W_CLK(W_CLK), 
        .wq2_ptr(wq2_ptr), .Wptr(Wptr), .WR_ADDR(WR_ADDR), .FULL(FULL) );
  FIFO_RD_PTR_WIDTH4 Read ( .R_INC(R_INC), .R_RST(R_RST), .R_CLK(R_CLK), 
        .rq2_ptr(rq2_ptr), .Rptr(Rptr), .RD_ADDR(RD_ADDR), .EMPTY(EMPTY) );
  DF_SYNC_PTR_WIDTH4_0 W_dff ( .in_ptr(Rptr), .CLK(W_CLK), .RST(n1), .out_ptr(
        wq2_ptr) );
  DF_SYNC_PTR_WIDTH4_1 R_dff ( .in_ptr(Wptr), .CLK(R_CLK), .RST(R_RST), 
        .out_ptr(rq2_ptr) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
endmodule


module PULSE_GEN ( CLK, RST, LVL_SIG, PULSE_SIG );
  input CLK, RST, LVL_SIG;
  output PULSE_SIG;
  wire   flop2, flop1;

  DFFRQX2M flop1_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(flop1) );
  DFFRQX2M flop2_reg ( .D(flop1), .CK(CLK), .RN(RST), .Q(flop2) );
  NOR2BX2M U3 ( .AN(flop1), .B(flop2), .Y(PULSE_SIG) );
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


module CLK_Divider_DIV_RATIO_WIDTH8_0 ( i_div_ratio, i_ref_clk, i_rst_n, 
        i_clk_en, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk_reg, flag, N11, N13, N14, N15, N16, N17, N18, N22, N23,
         N24, N25, N26, N27, N28, N33, N34, N35, N36, N37, N38, N39, N40, N55,
         N56, N57, N58, N59, N60, N61, N62, n19, n20, n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40;
  wire   [7:0] counter;
  assign N22 = i_div_ratio[1];
  assign N23 = i_div_ratio[2];
  assign N24 = i_div_ratio[3];
  assign N25 = i_div_ratio[4];
  assign N26 = i_div_ratio[5];
  assign N27 = i_div_ratio[6];
  assign N28 = i_div_ratio[7];

  CLK_Divider_DIV_RATIO_WIDTH8_0_DW01_inc_0 add_55 ( .A(counter), .SUM({N40, 
        N39, N38, N37, N36, N35, N34, N33}) );
  DFFRQX2M div_clk_reg_reg ( .D(n19), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        div_clk_reg) );
  DFFRQX2M flag_reg ( .D(n20), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \counter_reg[7]  ( .D(N62), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(N55), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[2]  ( .D(N57), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(N56), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  DFFRQX2M \counter_reg[6]  ( .D(N61), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[5]  ( .D(N60), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[4]  ( .D(N59), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[3]  ( .D(N58), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  NAND4X2M U3 ( .A(n18), .B(n17), .C(n16), .D(n15), .Y(n1) );
  MX2X2M U4 ( .A(div_clk_reg), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  INVX2M U5 ( .A(counter[0]), .Y(n21) );
  OR2X2M U6 ( .A(N23), .B(N22), .Y(n3) );
  AOI21BX2M U7 ( .A0(N22), .A1(N23), .B0N(n3), .Y(n2) );
  OAI211X2M U8 ( .A0(i_div_ratio[0]), .A1(n1), .B0(n24), .C0(n27), .Y(n26) );
  CLKINVX1M U9 ( .A(N22), .Y(N11) );
  OR2X1M U10 ( .A(n3), .B(N24), .Y(n4) );
  OAI2BB1X1M U11 ( .A0N(n3), .A1N(N24), .B0(n4), .Y(N13) );
  OR2X1M U12 ( .A(n4), .B(N25), .Y(n5) );
  OAI2BB1X1M U13 ( .A0N(n4), .A1N(N25), .B0(n5), .Y(N14) );
  OR2X1M U14 ( .A(n5), .B(N26), .Y(n6) );
  OAI2BB1X1M U15 ( .A0N(n5), .A1N(N26), .B0(n6), .Y(N15) );
  XNOR2X1M U16 ( .A(N27), .B(n6), .Y(N16) );
  NOR3X1M U17 ( .A(N27), .B(N28), .C(n6), .Y(N18) );
  OAI21X1M U18 ( .A0(N27), .A1(n6), .B0(N28), .Y(n7) );
  NAND2BX1M U19 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U20 ( .A(N13), .B(counter[2]), .Y(n18) );
  NOR2X1M U21 ( .A(n21), .B(N11), .Y(n8) );
  OAI22X1M U22 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n2), .Y(n17) );
  CLKNAND2X2M U23 ( .A(N11), .B(n21), .Y(n9) );
  AOI22X1M U24 ( .A0(n9), .A1(n2), .B0(n9), .B1(counter[1]), .Y(n10) );
  NOR3X1M U25 ( .A(n10), .B(N18), .C(counter[7]), .Y(n16) );
  CLKXOR2X2M U26 ( .A(N14), .B(counter[3]), .Y(n14) );
  CLKXOR2X2M U27 ( .A(N15), .B(counter[4]), .Y(n13) );
  CLKXOR2X2M U28 ( .A(N16), .B(counter[5]), .Y(n12) );
  CLKXOR2X2M U29 ( .A(N17), .B(counter[6]), .Y(n11) );
  NOR4X1M U30 ( .A(n14), .B(n13), .C(n12), .D(n11), .Y(n15) );
  NOR2X1M U31 ( .A(n22), .B(n23), .Y(n20) );
  CLKXOR2X2M U32 ( .A(n24), .B(flag), .Y(n22) );
  MXI2X1M U33 ( .A(n25), .B(n26), .S0(div_clk_reg), .Y(n19) );
  CLKNAND2X2M U34 ( .A(n27), .B(n26), .Y(n25) );
  NOR2BX1M U35 ( .AN(N40), .B(n26), .Y(N62) );
  NOR2BX1M U36 ( .AN(N39), .B(n26), .Y(N61) );
  NOR2BX1M U37 ( .AN(N38), .B(n26), .Y(N60) );
  NOR2BX1M U38 ( .AN(N37), .B(n26), .Y(N59) );
  NOR2BX1M U39 ( .AN(N36), .B(n26), .Y(N58) );
  NOR2BX1M U40 ( .AN(N35), .B(n26), .Y(N57) );
  NOR2BX1M U41 ( .AN(N34), .B(n26), .Y(N56) );
  NOR2BX1M U42 ( .AN(N33), .B(n26), .Y(N55) );
  CLKNAND2X2M U43 ( .A(n28), .B(i_div_ratio[0]), .Y(n24) );
  MXI2X1M U44 ( .A(n1), .B(n29), .S0(flag), .Y(n28) );
  CLKNAND2X2M U45 ( .A(n30), .B(n31), .Y(n29) );
  NOR4X1M U46 ( .A(counter[7]), .B(n32), .C(n33), .D(n34), .Y(n31) );
  CLKXOR2X2M U47 ( .A(counter[2]), .B(N24), .Y(n34) );
  CLKXOR2X2M U48 ( .A(counter[1]), .B(N23), .Y(n33) );
  CLKXOR2X2M U49 ( .A(counter[0]), .B(N22), .Y(n32) );
  NOR4X1M U50 ( .A(n35), .B(n36), .C(n37), .D(n38), .Y(n30) );
  CLKXOR2X2M U51 ( .A(counter[6]), .B(N28), .Y(n38) );
  CLKXOR2X2M U52 ( .A(counter[5]), .B(N27), .Y(n37) );
  CLKXOR2X2M U53 ( .A(counter[4]), .B(N26), .Y(n36) );
  CLKXOR2X2M U54 ( .A(counter[3]), .B(N25), .Y(n35) );
  CLKNAND2X2M U55 ( .A(i_rst_n), .B(n27), .Y(N0) );
  CLKINVX1M U56 ( .A(n23), .Y(n27) );
  OAI21X1M U57 ( .A0(n39), .A1(n40), .B0(i_clk_en), .Y(n23) );
  OR3X1M U58 ( .A(N23), .B(N24), .C(N22), .Y(n40) );
  OR4X1M U59 ( .A(N25), .B(N26), .C(N27), .D(N28), .Y(n39) );
endmodule


module MUX_CLKDIV_DIV_RATIO_WIDTH8 ( prescale, mux_div_ratio );
  input [5:0] prescale;
  output [7:0] mux_div_ratio;
  wire   n5, n6, n7, n8, n9, n14, n15, n16, n17;

  INVX2M U3 ( .A(1'b1), .Y(mux_div_ratio[4]) );
  INVX2M U5 ( .A(1'b1), .Y(mux_div_ratio[5]) );
  INVX2M U7 ( .A(1'b1), .Y(mux_div_ratio[6]) );
  INVX2M U9 ( .A(1'b1), .Y(mux_div_ratio[7]) );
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
  OAI211X2M U17 ( .A0(n8), .A1(n9), .B0(n17), .C0(n16), .Y(mux_div_ratio[0])
         );
  NAND2X2M U18 ( .A(n7), .B(n6), .Y(n9) );
  NOR4X1M U19 ( .A(prescale[5]), .B(prescale[4]), .C(prescale[3]), .D(n15), 
        .Y(n8) );
  INVX2M U20 ( .A(prescale[2]), .Y(n15) );
  INVX2M U21 ( .A(prescale[1]), .Y(n16) );
  INVX2M U22 ( .A(prescale[0]), .Y(n17) );
  INVX2M U23 ( .A(prescale[5]), .Y(n14) );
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


module CLK_Divider_DIV_RATIO_WIDTH8_1 ( i_div_ratio, i_ref_clk, i_rst_n, 
        i_clk_en, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N0, div_clk_reg, flag, N11, N13, N14, N15, N16, N17, N18, N22, N23,
         N24, N25, N26, N27, N28, N33, N34, N35, N36, N37, N38, N39, N40, N55,
         N56, N57, N58, N59, N60, N61, N62, n1, n2, n3, n4, n5, n6, n7, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n17, n18, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42;
  wire   [7:0] counter;
  assign N22 = i_div_ratio[1];
  assign N23 = i_div_ratio[2];
  assign N24 = i_div_ratio[3];
  assign N25 = i_div_ratio[4];
  assign N26 = i_div_ratio[5];
  assign N27 = i_div_ratio[6];
  assign N28 = i_div_ratio[7];

  CLK_Divider_DIV_RATIO_WIDTH8_1_DW01_inc_0 add_55 ( .A(counter), .SUM({N40, 
        N39, N38, N37, N36, N35, N34, N33}) );
  DFFRQX2M div_clk_reg_reg ( .D(n42), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        div_clk_reg) );
  DFFRQX2M flag_reg ( .D(n41), .CK(i_ref_clk), .RN(i_rst_n), .Q(flag) );
  DFFRQX2M \counter_reg[7]  ( .D(N62), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]) );
  DFFRQX2M \counter_reg[0]  ( .D(N55), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[0]) );
  DFFRQX2M \counter_reg[2]  ( .D(N57), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]) );
  DFFRQX2M \counter_reg[1]  ( .D(N56), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]) );
  DFFRQX2M \counter_reg[6]  ( .D(N61), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]) );
  DFFRQX2M \counter_reg[5]  ( .D(N60), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]) );
  DFFRQX2M \counter_reg[4]  ( .D(N59), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]) );
  DFFRQX2M \counter_reg[3]  ( .D(N58), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]) );
  NAND4X2M U3 ( .A(n18), .B(n17), .C(n16), .D(n15), .Y(n1) );
  MX2X2M U4 ( .A(div_clk_reg), .B(i_ref_clk), .S0(N0), .Y(o_div_clk) );
  OR2X2M U5 ( .A(N23), .B(N22), .Y(n3) );
  AOI21BX2M U6 ( .A0(N22), .A1(N23), .B0N(n3), .Y(n2) );
  INVX2M U7 ( .A(counter[0]), .Y(n21) );
  OAI211X2M U8 ( .A0(i_div_ratio[0]), .A1(n1), .B0(n24), .C0(n27), .Y(n26) );
  CLKINVX1M U9 ( .A(N22), .Y(N11) );
  OR2X1M U10 ( .A(n3), .B(N24), .Y(n4) );
  OAI2BB1X1M U11 ( .A0N(n3), .A1N(N24), .B0(n4), .Y(N13) );
  OR2X1M U12 ( .A(n4), .B(N25), .Y(n5) );
  OAI2BB1X1M U13 ( .A0N(n4), .A1N(N25), .B0(n5), .Y(N14) );
  OR2X1M U14 ( .A(n5), .B(N26), .Y(n6) );
  OAI2BB1X1M U15 ( .A0N(n5), .A1N(N26), .B0(n6), .Y(N15) );
  XNOR2X1M U16 ( .A(N27), .B(n6), .Y(N16) );
  NOR3X1M U17 ( .A(N27), .B(N28), .C(n6), .Y(N18) );
  OAI21X1M U18 ( .A0(N27), .A1(n6), .B0(N28), .Y(n7) );
  NAND2BX1M U19 ( .AN(N18), .B(n7), .Y(N17) );
  XNOR2X1M U20 ( .A(N13), .B(counter[2]), .Y(n18) );
  NOR2X1M U21 ( .A(n21), .B(N11), .Y(n8) );
  OAI22X1M U22 ( .A0(counter[1]), .A1(n8), .B0(n8), .B1(n2), .Y(n17) );
  CLKNAND2X2M U23 ( .A(N11), .B(n21), .Y(n9) );
  AOI22X1M U24 ( .A0(n9), .A1(n2), .B0(n9), .B1(counter[1]), .Y(n10) );
  NOR3X1M U25 ( .A(n10), .B(N18), .C(counter[7]), .Y(n16) );
  CLKXOR2X2M U26 ( .A(N14), .B(counter[3]), .Y(n14) );
  CLKXOR2X2M U27 ( .A(N15), .B(counter[4]), .Y(n13) );
  CLKXOR2X2M U28 ( .A(N16), .B(counter[5]), .Y(n12) );
  CLKXOR2X2M U29 ( .A(N17), .B(counter[6]), .Y(n11) );
  NOR4X1M U30 ( .A(n14), .B(n13), .C(n12), .D(n11), .Y(n15) );
  NOR2X1M U31 ( .A(n22), .B(n23), .Y(n41) );
  CLKXOR2X2M U32 ( .A(n24), .B(flag), .Y(n22) );
  MXI2X1M U33 ( .A(n25), .B(n26), .S0(div_clk_reg), .Y(n42) );
  CLKNAND2X2M U34 ( .A(n27), .B(n26), .Y(n25) );
  NOR2BX1M U35 ( .AN(N40), .B(n26), .Y(N62) );
  NOR2BX1M U36 ( .AN(N39), .B(n26), .Y(N61) );
  NOR2BX1M U37 ( .AN(N38), .B(n26), .Y(N60) );
  NOR2BX1M U38 ( .AN(N37), .B(n26), .Y(N59) );
  NOR2BX1M U39 ( .AN(N36), .B(n26), .Y(N58) );
  NOR2BX1M U40 ( .AN(N35), .B(n26), .Y(N57) );
  NOR2BX1M U41 ( .AN(N34), .B(n26), .Y(N56) );
  NOR2BX1M U42 ( .AN(N33), .B(n26), .Y(N55) );
  CLKNAND2X2M U43 ( .A(n28), .B(i_div_ratio[0]), .Y(n24) );
  MXI2X1M U44 ( .A(n1), .B(n29), .S0(flag), .Y(n28) );
  CLKNAND2X2M U45 ( .A(n30), .B(n31), .Y(n29) );
  NOR4X1M U46 ( .A(counter[7]), .B(n32), .C(n33), .D(n34), .Y(n31) );
  CLKXOR2X2M U47 ( .A(counter[2]), .B(N24), .Y(n34) );
  CLKXOR2X2M U48 ( .A(counter[1]), .B(N23), .Y(n33) );
  CLKXOR2X2M U49 ( .A(counter[0]), .B(N22), .Y(n32) );
  NOR4X1M U50 ( .A(n35), .B(n36), .C(n37), .D(n38), .Y(n30) );
  CLKXOR2X2M U51 ( .A(counter[6]), .B(N28), .Y(n38) );
  CLKXOR2X2M U52 ( .A(counter[5]), .B(N27), .Y(n37) );
  CLKXOR2X2M U53 ( .A(counter[4]), .B(N26), .Y(n36) );
  CLKXOR2X2M U54 ( .A(counter[3]), .B(N25), .Y(n35) );
  CLKNAND2X2M U55 ( .A(i_rst_n), .B(n27), .Y(N0) );
  CLKINVX1M U56 ( .A(n23), .Y(n27) );
  OAI21X1M U57 ( .A0(n39), .A1(n40), .B0(i_clk_en), .Y(n23) );
  OR3X1M U58 ( .A(N23), .B(N24), .C(N22), .Y(n40) );
  OR4X1M U59 ( .A(N25), .B(N26), .C(N27), .D(N28), .Y(n39) );
endmodule


module UART_TX_serializer_DATA_WIDTH8 ( P_DATA, CLK, RST, Ser_EN, DATA_VALID, 
        busy, Ser_Data, Ser_Done );
  input [7:0] P_DATA;
  input CLK, RST, Ser_EN, DATA_VALID, busy;
  output Ser_Data, Ser_Done;
  wire   N26, N27, N37, N38, n3, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n1, n2, n4, n5
;
  wire   [7:0] data_reg;
  wire   [2:0] out_count;

  DFFRQX2M \data_reg_reg[7]  ( .D(n27), .CK(CLK), .RN(RST), .Q(data_reg[7]) );
  DFFRQX2M \data_reg_reg[6]  ( .D(n20), .CK(CLK), .RN(RST), .Q(data_reg[6]) );
  DFFRQX2M \data_reg_reg[5]  ( .D(n21), .CK(CLK), .RN(RST), .Q(data_reg[5]) );
  DFFRQX2M \data_reg_reg[4]  ( .D(n22), .CK(CLK), .RN(RST), .Q(data_reg[4]) );
  DFFRQX2M \data_reg_reg[3]  ( .D(n23), .CK(CLK), .RN(RST), .Q(data_reg[3]) );
  DFFRQX2M \data_reg_reg[2]  ( .D(n24), .CK(CLK), .RN(RST), .Q(data_reg[2]) );
  DFFRQX2M \data_reg_reg[1]  ( .D(n25), .CK(CLK), .RN(RST), .Q(data_reg[1]) );
  DFFRQX2M Ser_Done_reg ( .D(N26), .CK(CLK), .RN(RST), .Q(Ser_Done) );
  DFFRX1M \data_reg_reg[0]  ( .D(n26), .CK(CLK), .RN(RST), .QN(n3) );
  DFFRQX2M \out_count_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(out_count[2])
         );
  DFFRQX2M \out_count_reg[1]  ( .D(N38), .CK(CLK), .RN(RST), .Q(out_count[1])
         );
  DFFRQX2M \out_count_reg[0]  ( .D(N37), .CK(CLK), .RN(RST), .Q(out_count[0])
         );
  DFFRQX2M Ser_Data_reg ( .D(N27), .CK(CLK), .RN(RST), .Q(Ser_Data) );
  NOR2BX2M U3 ( .AN(n1), .B(n5), .Y(n9) );
  INVX2M U4 ( .A(n16), .Y(n5) );
  INVX2M U5 ( .A(Ser_EN), .Y(n2) );
  BUFX2M U6 ( .A(n7), .Y(n1) );
  OAI2B1X2M U7 ( .A1N(DATA_VALID), .A0(busy), .B0(n16), .Y(n7) );
  NAND2X2M U8 ( .A(Ser_EN), .B(n19), .Y(n16) );
  NOR2X2M U9 ( .A(n2), .B(n19), .Y(N26) );
  OAI2B1X2M U10 ( .A1N(data_reg[1]), .A0(n1), .B0(n14), .Y(n25) );
  AOI22X1M U11 ( .A0(data_reg[2]), .A1(n5), .B0(P_DATA[1]), .B1(n9), .Y(n14)
         );
  OAI2B1X2M U12 ( .A1N(data_reg[2]), .A0(n1), .B0(n13), .Y(n24) );
  AOI22X1M U13 ( .A0(data_reg[3]), .A1(n5), .B0(P_DATA[2]), .B1(n9), .Y(n13)
         );
  OAI2B1X2M U14 ( .A1N(data_reg[3]), .A0(n1), .B0(n12), .Y(n23) );
  AOI22X1M U15 ( .A0(data_reg[4]), .A1(n5), .B0(P_DATA[3]), .B1(n9), .Y(n12)
         );
  OAI2B1X2M U16 ( .A1N(data_reg[4]), .A0(n1), .B0(n11), .Y(n22) );
  AOI22X1M U17 ( .A0(data_reg[5]), .A1(n5), .B0(P_DATA[4]), .B1(n9), .Y(n11)
         );
  OAI2B1X2M U18 ( .A1N(data_reg[5]), .A0(n1), .B0(n10), .Y(n21) );
  AOI22X1M U19 ( .A0(data_reg[6]), .A1(n5), .B0(P_DATA[5]), .B1(n9), .Y(n10)
         );
  OAI2B1X2M U20 ( .A1N(data_reg[6]), .A0(n1), .B0(n8), .Y(n20) );
  AOI22X1M U21 ( .A0(data_reg[7]), .A1(n5), .B0(P_DATA[6]), .B1(n9), .Y(n8) );
  NAND3X2M U22 ( .A(out_count[1]), .B(out_count[0]), .C(out_count[2]), .Y(n19)
         );
  OAI21X2M U23 ( .A0(n1), .A1(n3), .B0(n15), .Y(n26) );
  AOI22X1M U24 ( .A0(data_reg[1]), .A1(n5), .B0(P_DATA[0]), .B1(n9), .Y(n15)
         );
  INVX2M U25 ( .A(n17), .Y(n4) );
  AOI32X1M U26 ( .A0(n5), .A1(out_count[0]), .A2(out_count[1]), .B0(
        out_count[2]), .B1(n5), .Y(n17) );
  AO2B2X2M U27 ( .B0(P_DATA[7]), .B1(n9), .A0(data_reg[7]), .A1N(n1), .Y(n27)
         );
  NOR2X2M U28 ( .A(n2), .B(n3), .Y(N27) );
  NOR2X2M U29 ( .A(n18), .B(n16), .Y(N38) );
  XNOR2X2M U30 ( .A(out_count[1]), .B(out_count[0]), .Y(n18) );
  NOR2X2M U31 ( .A(out_count[0]), .B(n16), .Y(N37) );
endmodule


module UART_TX_FSM_DATA_WIDTH8 ( DATA_VALID, CLK, RST, Ser_Done, PAR_EN, busy, 
        Ser_EN, mux_sel );
  output [1:0] mux_sel;
  input DATA_VALID, CLK, RST, Ser_Done, PAR_EN;
  output busy, Ser_EN;
  wire   n3, n4, n5, n6, n7, n1, n2;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]) );
  INVX2M U3 ( .A(mux_sel[1]), .Y(Ser_EN) );
  OAI2B2X1M U4 ( .A1N(n3), .A0(n4), .B0(mux_sel[0]), .B1(n1), .Y(next_state[2]) );
  NAND2X2M U5 ( .A(n7), .B(n2), .Y(mux_sel[1]) );
  XNOR2X2M U6 ( .A(n1), .B(current_state[0]), .Y(n7) );
  INVX2M U7 ( .A(current_state[1]), .Y(n1) );
  NAND2X2M U8 ( .A(current_state[0]), .B(n2), .Y(mux_sel[0]) );
  INVX2M U9 ( .A(current_state[2]), .Y(n2) );
  NOR3X2M U10 ( .A(n5), .B(current_state[2]), .C(current_state[0]), .Y(
        next_state[0]) );
  AOI32X1M U11 ( .A0(Ser_Done), .A1(current_state[1]), .A2(PAR_EN), .B0(
        DATA_VALID), .B1(n1), .Y(n5) );
  NAND3X2M U12 ( .A(mux_sel[0]), .B(n4), .C(n6), .Y(busy) );
  NAND3BX2M U13 ( .AN(current_state[0]), .B(n1), .C(current_state[2]), .Y(n6)
         );
  NAND2X2M U14 ( .A(current_state[1]), .B(n2), .Y(n4) );
  OAI32X1M U15 ( .A0(n4), .A1(current_state[0]), .A2(n3), .B0(current_state[1]), .B1(mux_sel[0]), .Y(next_state[1]) );
  NOR2BX2M U16 ( .AN(Ser_Done), .B(PAR_EN), .Y(n3) );
endmodule


module UART_TX_ParityCalc_DATA_WIDTH8 ( P_DATA, DATA_VALID, busy, PAR_TYPE, 
        CLK, RST, par_bit );
  input [7:0] P_DATA;
  input DATA_VALID, busy, PAR_TYPE, CLK, RST;
  output par_bit;
  wire   N7, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13;
  wire   [7:0] data_reg;

  DFFRQX2M \data_reg_reg[4]  ( .D(n10), .CK(CLK), .RN(RST), .Q(data_reg[4]) );
  DFFRQX2M \data_reg_reg[0]  ( .D(n6), .CK(CLK), .RN(RST), .Q(data_reg[0]) );
  DFFRQX2M \data_reg_reg[2]  ( .D(n8), .CK(CLK), .RN(RST), .Q(data_reg[2]) );
  DFFRQX2M \data_reg_reg[7]  ( .D(n13), .CK(CLK), .RN(RST), .Q(data_reg[7]) );
  DFFRQX2M \data_reg_reg[3]  ( .D(n9), .CK(CLK), .RN(RST), .Q(data_reg[3]) );
  DFFRQX2M \data_reg_reg[5]  ( .D(n11), .CK(CLK), .RN(RST), .Q(data_reg[5]) );
  DFFRQX2M \data_reg_reg[1]  ( .D(n7), .CK(CLK), .RN(RST), .Q(data_reg[1]) );
  DFFRQX2M \data_reg_reg[6]  ( .D(n12), .CK(CLK), .RN(RST), .Q(data_reg[6]) );
  DFFRQX2M par_bit_reg ( .D(N7), .CK(CLK), .RN(RST), .Q(par_bit) );
  NOR2BX2M U3 ( .AN(DATA_VALID), .B(busy), .Y(n1) );
  XOR3XLM U4 ( .A(n2), .B(n3), .C(PAR_TYPE), .Y(N7) );
  XOR3XLM U5 ( .A(data_reg[5]), .B(data_reg[4]), .C(n5), .Y(n2) );
  XOR3XLM U6 ( .A(data_reg[1]), .B(data_reg[0]), .C(n4), .Y(n3) );
  CLKXOR2X2M U7 ( .A(data_reg[7]), .B(data_reg[6]), .Y(n5) );
  AO2B2X2M U8 ( .B0(P_DATA[0]), .B1(n1), .A0(data_reg[0]), .A1N(n1), .Y(n6) );
  AO2B2X2M U9 ( .B0(P_DATA[1]), .B1(n1), .A0(data_reg[1]), .A1N(n1), .Y(n7) );
  AO2B2X2M U10 ( .B0(P_DATA[2]), .B1(n1), .A0(data_reg[2]), .A1N(n1), .Y(n8)
         );
  AO2B2X2M U11 ( .B0(P_DATA[3]), .B1(n1), .A0(data_reg[3]), .A1N(n1), .Y(n9)
         );
  AO2B2X2M U12 ( .B0(P_DATA[4]), .B1(n1), .A0(data_reg[4]), .A1N(n1), .Y(n10)
         );
  AO2B2X2M U13 ( .B0(P_DATA[5]), .B1(n1), .A0(data_reg[5]), .A1N(n1), .Y(n11)
         );
  AO2B2X2M U14 ( .B0(P_DATA[6]), .B1(n1), .A0(data_reg[6]), .A1N(n1), .Y(n12)
         );
  AO2B2X2M U15 ( .B0(P_DATA[7]), .B1(n1), .A0(data_reg[7]), .A1N(n1), .Y(n13)
         );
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


module UART_TX_TOP_DATA_WIDTH8 ( P_DATA, CLK, RST, DATA_VALID, PAR_EN, 
        PAR_TYPE, TX_OUT, busy );
  input [7:0] P_DATA;
  input CLK, RST, DATA_VALID, PAR_EN, PAR_TYPE;
  output TX_OUT, busy;
  wire   Ser_EN, Ser_Data, Ser_Done, par_bit, n1, n2;
  wire   [1:0] mux_sel;

  UART_TX_serializer_DATA_WIDTH8 serializer ( .P_DATA(P_DATA), .CLK(CLK), 
        .RST(n1), .Ser_EN(Ser_EN), .DATA_VALID(DATA_VALID), .busy(busy), 
        .Ser_Data(Ser_Data), .Ser_Done(Ser_Done) );
  UART_TX_FSM_DATA_WIDTH8 fsm ( .DATA_VALID(DATA_VALID), .CLK(CLK), .RST(n1), 
        .Ser_Done(Ser_Done), .PAR_EN(PAR_EN), .busy(busy), .Ser_EN(Ser_EN), 
        .mux_sel(mux_sel) );
  UART_TX_ParityCalc_DATA_WIDTH8 parity_calc ( .P_DATA(P_DATA), .DATA_VALID(
        DATA_VALID), .busy(busy), .PAR_TYPE(PAR_TYPE), .CLK(CLK), .RST(n1), 
        .par_bit(par_bit) );
  UART_TX_MUX mux ( .mux_sel(mux_sel), .par_bit(par_bit), .Ser_Data(Ser_Data), 
        .TX_OUT(TX_OUT) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module Edge_Bit_Counter ( edge_cnt_en, CLK, RST, prescale, bit_done, bit_cnt, 
        edge_cnt );
  input [5:0] prescale;
  output [3:0] bit_cnt;
  output [4:0] edge_cnt;
  input edge_cnt_en, CLK, RST;
  output bit_done;
  wire   N7, N8, N9, N10, N11, N12, N13, N14, N20, N21, N22, N23, N24, N30,
         N31, N32, N33, N34, N35, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, \add_29/carry[4] , \add_29/carry[3] , \add_29/carry[2] , n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n20, n21, n22, n23, n24, n25, n26, n27;

  DFFRX1M \edge_cnt_reg[4]  ( .D(N35), .CK(CLK), .RN(RST), .Q(edge_cnt[4]) );
  DFFRX1M \edge_cnt_reg[3]  ( .D(N34), .CK(CLK), .RN(RST), .Q(edge_cnt[3]) );
  DFFRX1M \edge_cnt_reg[2]  ( .D(N33), .CK(CLK), .RN(RST), .Q(edge_cnt[2]) );
  DFFRX1M \edge_cnt_reg[1]  ( .D(N32), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  DFFRX1M \edge_cnt_reg[0]  ( .D(N31), .CK(CLK), .RN(RST), .Q(edge_cnt[0]), 
        .QN(N20) );
  DFFRX1M bit_done_reg ( .D(N30), .CK(CLK), .RN(RST), .Q(bit_done) );
  DFFRX1M \bit_cnt_reg[0]  ( .D(n18), .CK(CLK), .RN(RST), .Q(bit_cnt[0]), .QN(
        n26) );
  DFFRX1M \bit_cnt_reg[2]  ( .D(n16), .CK(CLK), .RN(RST), .Q(bit_cnt[2]) );
  DFFRX1M \bit_cnt_reg[1]  ( .D(n17), .CK(CLK), .RN(RST), .Q(bit_cnt[1]), .QN(
        n27) );
  DFFRX1M \bit_cnt_reg[3]  ( .D(n19), .CK(CLK), .RN(RST), .Q(bit_cnt[3]) );
  NOR2X2M U3 ( .A(n25), .B(n24), .Y(N30) );
  INVX2M U4 ( .A(n13), .Y(n23) );
  NOR2X2M U5 ( .A(n24), .B(N14), .Y(n13) );
  NOR3X2M U6 ( .A(n27), .B(n26), .C(n25), .Y(n11) );
  INVX2M U7 ( .A(N14), .Y(n25) );
  INVX2M U8 ( .A(edge_cnt_en), .Y(n24) );
  AND2X2M U9 ( .A(N21), .B(n13), .Y(N32) );
  AND2X2M U10 ( .A(N22), .B(n13), .Y(N33) );
  AND2X2M U11 ( .A(N23), .B(n13), .Y(N34) );
  OAI32X1M U12 ( .A0(n24), .A1(bit_cnt[0]), .A2(n13), .B0(n26), .B1(n23), .Y(
        n18) );
  OAI22X1M U13 ( .A0(n27), .A1(n23), .B0(n12), .B1(n24), .Y(n17) );
  AOI32X1M U14 ( .A0(n23), .A1(n27), .A2(bit_cnt[0]), .B0(bit_cnt[1]), .B1(n26), .Y(n12) );
  NOR2X2M U15 ( .A(n14), .B(n24), .Y(n19) );
  CLKXOR2X2M U16 ( .A(n15), .B(bit_cnt[3]), .Y(n14) );
  NAND2X2M U17 ( .A(n11), .B(bit_cnt[2]), .Y(n15) );
  NOR2X2M U18 ( .A(n10), .B(n24), .Y(n16) );
  XNOR2X2M U19 ( .A(n11), .B(bit_cnt[2]), .Y(n10) );
  AND2X2M U20 ( .A(N24), .B(n13), .Y(N35) );
  AND2X2M U21 ( .A(N20), .B(n13), .Y(N31) );
  ADDHX1M U22 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_29/carry[2] ), .S(
        N21) );
  ADDHX1M U23 ( .A(edge_cnt[2]), .B(\add_29/carry[2] ), .CO(\add_29/carry[3] ), 
        .S(N22) );
  ADDHX1M U24 ( .A(edge_cnt[3]), .B(\add_29/carry[3] ), .CO(\add_29/carry[4] ), 
        .S(N23) );
  OR2X2M U25 ( .A(prescale[1]), .B(prescale[0]), .Y(n1) );
  CLKINVX1M U26 ( .A(prescale[0]), .Y(N7) );
  OAI2BB1X1M U27 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n1), .Y(N8) );
  OR2X1M U28 ( .A(n1), .B(prescale[2]), .Y(n2) );
  OAI2BB1X1M U29 ( .A0N(n1), .A1N(prescale[2]), .B0(n2), .Y(N9) );
  OR2X1M U30 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U31 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N10) );
  OR2X1M U32 ( .A(n3), .B(prescale[4]), .Y(n4) );
  OAI2BB1X1M U33 ( .A0N(n3), .A1N(prescale[4]), .B0(n4), .Y(N11) );
  NOR2X1M U34 ( .A(n4), .B(prescale[5]), .Y(N13) );
  AO21XLM U35 ( .A0(n4), .A1(prescale[5]), .B0(N13), .Y(N12) );
  CLKXOR2X2M U36 ( .A(\add_29/carry[4] ), .B(edge_cnt[4]), .Y(N24) );
  NOR2BX1M U37 ( .AN(edge_cnt[0]), .B(N7), .Y(n5) );
  OAI2B2X1M U38 ( .A1N(N8), .A0(n5), .B0(edge_cnt[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U39 ( .AN(N7), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U40 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N8), .B1(n6), .Y(n7) );
  NAND4BBX1M U41 ( .AN(N13), .BN(N12), .C(n8), .D(n7), .Y(n22) );
  CLKXOR2X2M U42 ( .A(N11), .B(edge_cnt[4]), .Y(n21) );
  CLKXOR2X2M U43 ( .A(N9), .B(edge_cnt[2]), .Y(n20) );
  CLKXOR2X2M U44 ( .A(N10), .B(edge_cnt[3]), .Y(n9) );
  NOR4X1M U45 ( .A(n22), .B(n21), .C(n20), .D(n9), .Y(N14) );
endmodule


module Parity_Check ( par_chk_en, sampled_bit, CLK, RST, PAR_TYPE, frame_end, 
        P_DATA, par_error );
  input [7:0] P_DATA;
  input par_chk_en, sampled_bit, CLK, RST, PAR_TYPE, frame_end;
  output par_error;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n1;

  DFFRX2M par_error_reg ( .D(n9), .CK(CLK), .RN(RST), .Q(par_error) );
  XOR3XLM U3 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n7), .Y(n6) );
  XNOR2X2M U4 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n7) );
  XOR3XLM U5 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n8), .Y(n5) );
  XNOR2X2M U6 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n8) );
  NOR2X2M U7 ( .A(frame_end), .B(n2), .Y(n9) );
  AOI22X1M U8 ( .A0(par_chk_en), .A1(n3), .B0(par_error), .B1(n1), .Y(n2) );
  INVX2M U9 ( .A(par_chk_en), .Y(n1) );
  XOR3XLM U10 ( .A(n4), .B(n5), .C(n6), .Y(n3) );
  CLKXOR2X2M U11 ( .A(sampled_bit), .B(PAR_TYPE), .Y(n4) );
endmodule


module Start_Check ( strt_chk_en, sampled_bit, CLK, RST, frame_end, 
        strt_glitch );
  input strt_chk_en, sampled_bit, CLK, RST, frame_end;
  output strt_glitch;
  wire   n2, n3, n1;

  DFFRX1M strt_glitch_reg ( .D(n3), .CK(CLK), .RN(RST), .Q(strt_glitch) );
  NOR2X2M U3 ( .A(frame_end), .B(n2), .Y(n3) );
  AOI22X1M U4 ( .A0(strt_chk_en), .A1(sampled_bit), .B0(strt_glitch), .B1(n1), 
        .Y(n2) );
  INVX2M U5 ( .A(strt_chk_en), .Y(n1) );
endmodule


module Stop_Check ( stp_chk_en, sampled_bit, CLK, RST, frame_end, stp_error );
  input stp_chk_en, sampled_bit, CLK, RST, frame_end;
  output stp_error;
  wire   n2, n3, n1;

  DFFRX2M stp_error_reg ( .D(n3), .CK(CLK), .RN(RST), .Q(stp_error) );
  NOR2X2M U3 ( .A(frame_end), .B(n2), .Y(n3) );
  AOI2BB2XLM U4 ( .B0(stp_error), .B1(n1), .A0N(sampled_bit), .A1N(n1), .Y(n2)
         );
  INVX2M U5 ( .A(stp_chk_en), .Y(n1) );
endmodule


module Data_Sampling ( prescale, data_sample_en, edge_cnt, RX_IN, CLK, RST, 
        sampled_bit );
  input [5:0] prescale;
  input [4:0] edge_cnt;
  input data_sample_en, RX_IN, CLK, RST;
  output sampled_bit;
  wire   sample_reg1, sample_reg2, n11, n13, n18, n19, n21, n23, n24, n25, n26,
         n27, \add_15/carry[4] , \add_15/carry[3] , \add_15/carry[2] , n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n10, n12, n14, n15, n16, n17, n20, n22,
         n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44;
  wire   [5:0] sample1;
  wire   [5:0] sample3;

  DFFRX1M sampled_bit_reg ( .D(n24), .CK(CLK), .RN(RST), .Q(sampled_bit) );
  DFFRX1M sample_reg2_reg ( .D(n26), .CK(CLK), .RN(RST), .Q(sample_reg2), .QN(
        n43) );
  DFFRX1M sample_reg1_reg ( .D(n27), .CK(CLK), .RN(RST), .Q(sample_reg1), .QN(
        n42) );
  DFFRX1M sample_reg3_reg ( .D(n25), .CK(CLK), .RN(RST), .QN(n44) );
  OR4X1M U3 ( .A(n40), .B(n39), .C(n38), .D(n37), .Y(n1) );
  OR4X1M U4 ( .A(n32), .B(n31), .C(n30), .D(n29), .Y(n2) );
  OR4X1M U5 ( .A(n16), .B(n15), .C(n14), .D(n12), .Y(n3) );
  INVX2M U6 ( .A(data_sample_en), .Y(n41) );
  OAI22X1M U7 ( .A0(n1), .A1(n18), .B0(n19), .B1(n44), .Y(n25) );
  NOR2X2M U8 ( .A(n41), .B(n1), .Y(n19) );
  OAI22X1M U9 ( .A0(n18), .A1(n2), .B0(n21), .B1(n43), .Y(n26) );
  NOR2X2M U10 ( .A(n41), .B(n2), .Y(n21) );
  OAI22X1M U11 ( .A0(n18), .A1(n3), .B0(n23), .B1(n42), .Y(n27) );
  NOR2X2M U12 ( .A(n41), .B(n3), .Y(n23) );
  NAND2X2M U13 ( .A(RX_IN), .B(data_sample_en), .Y(n18) );
  OAI2BB2X1M U14 ( .B0(n11), .B1(n41), .A0N(sampled_bit), .A1N(n41), .Y(n24)
         );
  AOI21X2M U15 ( .A0(sample_reg2), .A1(sample_reg1), .B0(n13), .Y(n11) );
  AOI21X2M U16 ( .A0(n43), .A1(n42), .B0(n44), .Y(n13) );
  OR2X2M U17 ( .A(prescale[2]), .B(prescale[1]), .Y(n4) );
  ADDHX1M U18 ( .A(prescale[4]), .B(\add_15/carry[3] ), .CO(\add_15/carry[4] ), 
        .S(sample3[3]) );
  ADDHX1M U19 ( .A(prescale[3]), .B(\add_15/carry[2] ), .CO(\add_15/carry[3] ), 
        .S(sample3[2]) );
  ADDHX1M U20 ( .A(prescale[2]), .B(prescale[1]), .CO(\add_15/carry[2] ), .S(
        sample3[1]) );
  ADDHX1M U21 ( .A(prescale[5]), .B(\add_15/carry[4] ), .CO(sample3[5]), .S(
        sample3[4]) );
  CLKINVX1M U22 ( .A(prescale[1]), .Y(sample1[0]) );
  OAI2BB1X1M U23 ( .A0N(prescale[1]), .A1N(prescale[2]), .B0(n4), .Y(
        sample1[1]) );
  OR2X1M U24 ( .A(n4), .B(prescale[3]), .Y(n5) );
  OAI2BB1X1M U25 ( .A0N(n4), .A1N(prescale[3]), .B0(n5), .Y(sample1[2]) );
  XNOR2X1M U26 ( .A(prescale[4]), .B(n5), .Y(sample1[3]) );
  NOR3X1M U27 ( .A(prescale[4]), .B(prescale[5]), .C(n5), .Y(sample1[5]) );
  OAI21X1M U28 ( .A0(prescale[4]), .A1(n5), .B0(prescale[5]), .Y(n6) );
  NAND2BX1M U29 ( .AN(sample1[5]), .B(n6), .Y(sample1[4]) );
  NOR2BX1M U30 ( .AN(sample1[0]), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U31 ( .A1N(edge_cnt[1]), .A0(n7), .B0(sample1[1]), .B1(n7), .Y(n10) );
  NOR2BX1M U32 ( .AN(edge_cnt[0]), .B(sample1[0]), .Y(n8) );
  OAI2B2X1M U33 ( .A1N(sample1[1]), .A0(n8), .B0(edge_cnt[1]), .B1(n8), .Y(n9)
         );
  NAND3BX1M U34 ( .AN(sample1[5]), .B(n10), .C(n9), .Y(n16) );
  CLKXOR2X2M U35 ( .A(sample1[4]), .B(edge_cnt[4]), .Y(n15) );
  CLKXOR2X2M U36 ( .A(sample1[2]), .B(edge_cnt[2]), .Y(n14) );
  CLKXOR2X2M U37 ( .A(sample1[3]), .B(edge_cnt[3]), .Y(n12) );
  CLKXOR2X2M U38 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n32) );
  NOR2BX1M U39 ( .AN(prescale[1]), .B(edge_cnt[0]), .Y(n17) );
  OAI2B2X1M U40 ( .A1N(edge_cnt[1]), .A0(n17), .B0(prescale[2]), .B1(n17), .Y(
        n28) );
  NOR2BX1M U41 ( .AN(edge_cnt[0]), .B(prescale[1]), .Y(n20) );
  OAI2B2X1M U42 ( .A1N(prescale[2]), .A0(n20), .B0(edge_cnt[1]), .B1(n20), .Y(
        n22) );
  CLKNAND2X2M U43 ( .A(n28), .B(n22), .Y(n31) );
  CLKXOR2X2M U44 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n30) );
  CLKXOR2X2M U45 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n29) );
  NOR2BX1M U46 ( .AN(sample1[0]), .B(edge_cnt[0]), .Y(n33) );
  OAI2B2X1M U47 ( .A1N(edge_cnt[1]), .A0(n33), .B0(sample3[1]), .B1(n33), .Y(
        n36) );
  NOR2BX1M U48 ( .AN(edge_cnt[0]), .B(sample1[0]), .Y(n34) );
  OAI2B2X1M U49 ( .A1N(sample3[1]), .A0(n34), .B0(edge_cnt[1]), .B1(n34), .Y(
        n35) );
  NAND3BX1M U50 ( .AN(sample3[5]), .B(n36), .C(n35), .Y(n40) );
  CLKXOR2X2M U51 ( .A(sample3[4]), .B(edge_cnt[4]), .Y(n39) );
  CLKXOR2X2M U52 ( .A(sample3[2]), .B(edge_cnt[2]), .Y(n38) );
  CLKXOR2X2M U53 ( .A(sample3[3]), .B(edge_cnt[3]), .Y(n37) );
endmodule


module Deserializer_DATA_WIDTH8 ( deser_en, sampled_bit, CLK, RST, P_DATA );
  output [7:0] P_DATA;
  input deser_en, sampled_bit, CLK, RST;
  wire   n9, n10, n11, n12, n13, n14, n15, n16, n1, n2, n3, n4, n5, n6, n7, n8,
         n17;

  DFFRX1M \P_DATA_reg[7]  ( .D(n16), .CK(CLK), .RN(RST), .Q(P_DATA[7]), .QN(n3) );
  DFFRX1M \P_DATA_reg[6]  ( .D(n15), .CK(CLK), .RN(RST), .Q(P_DATA[6]), .QN(n4) );
  DFFRX1M \P_DATA_reg[5]  ( .D(n14), .CK(CLK), .RN(RST), .Q(P_DATA[5]), .QN(n5) );
  DFFRX1M \P_DATA_reg[4]  ( .D(n13), .CK(CLK), .RN(RST), .Q(P_DATA[4]), .QN(n6) );
  DFFRX1M \P_DATA_reg[3]  ( .D(n12), .CK(CLK), .RN(RST), .Q(P_DATA[3]), .QN(n7) );
  DFFRX1M \P_DATA_reg[2]  ( .D(n11), .CK(CLK), .RN(RST), .Q(P_DATA[2]), .QN(n8) );
  DFFRX1M \P_DATA_reg[1]  ( .D(n10), .CK(CLK), .RN(RST), .Q(P_DATA[1]), .QN(
        n17) );
  DFFRX1M \P_DATA_reg[0]  ( .D(n9), .CK(CLK), .RN(RST), .Q(P_DATA[0]) );
  OAI22X1M U2 ( .A0(n2), .A1(n8), .B0(n1), .B1(n17), .Y(n10) );
  OAI22X1M U3 ( .A0(n2), .A1(n7), .B0(n1), .B1(n8), .Y(n11) );
  OAI22X1M U4 ( .A0(n2), .A1(n6), .B0(n1), .B1(n7), .Y(n12) );
  OAI22X1M U5 ( .A0(n2), .A1(n5), .B0(n1), .B1(n6), .Y(n13) );
  OAI22X1M U6 ( .A0(n2), .A1(n4), .B0(n1), .B1(n5), .Y(n14) );
  OAI22X1M U7 ( .A0(n2), .A1(n3), .B0(n1), .B1(n4), .Y(n15) );
  INVX2M U8 ( .A(n1), .Y(n2) );
  OAI2BB2X1M U9 ( .B0(n1), .B1(n3), .A0N(sampled_bit), .A1N(n1), .Y(n16) );
  OAI2BB2X1M U10 ( .B0(n17), .B1(n2), .A0N(P_DATA[0]), .A1N(n2), .Y(n9) );
  BUFX2M U11 ( .A(deser_en), .Y(n1) );
endmodule


module UART_RX_FSM ( RX_IN, PAR_EN, par_error, strt_glitch, stp_error, 
        edge_cnt, bit_cnt, bit_done, CLK, RST, edge_cnt_en, data_sample_en, 
        par_chk_en, strt_chk_en, stp_chk_en, deser_en, DATA_VALID, frame_end
 );
  input [4:0] edge_cnt;
  input [3:0] bit_cnt;
  input RX_IN, PAR_EN, par_error, strt_glitch, stp_error, bit_done, CLK, RST;
  output edge_cnt_en, data_sample_en, par_chk_en, strt_chk_en, stp_chk_en,
         deser_en, DATA_VALID, frame_end;
  wire   N71, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n2, n3, n4,
         n5, n6, n18;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRX1M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]), .QN(n4) );
  DFFRX1M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRX1M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]), .QN(n2) );
  DFFRX1M frame_end_reg ( .D(N71), .CK(CLK), .RN(RST), .Q(frame_end) );
  NOR4XLM U3 ( .A(n17), .B(current_state[1]), .C(stp_error), .D(par_error), 
        .Y(DATA_VALID) );
  AOI2B1X1M U4 ( .A1N(next_state[0]), .A0(next_state[2]), .B0(n9), .Y(N71) );
  INVX2M U5 ( .A(n12), .Y(n3) );
  NOR3X2M U6 ( .A(n2), .B(n5), .C(n3), .Y(par_chk_en) );
  NOR2X2M U7 ( .A(n9), .B(n5), .Y(stp_chk_en) );
  INVX2M U8 ( .A(n13), .Y(n6) );
  OAI2B2X1M U9 ( .A1N(stp_chk_en), .A0(stp_error), .B0(current_state[2]), .B1(
        n14), .Y(next_state[0]) );
  AOI22X1M U10 ( .A0(n15), .A1(n2), .B0(current_state[0]), .B1(n5), .Y(n14) );
  OAI32X1M U11 ( .A0(n18), .A1(n4), .A2(n13), .B0(current_state[1]), .B1(RX_IN), .Y(n15) );
  NOR2X2M U12 ( .A(n4), .B(current_state[2]), .Y(n12) );
  NOR4X1M U13 ( .A(n2), .B(n5), .C(current_state[1]), .D(current_state[2]), 
        .Y(strt_chk_en) );
  OAI2B2X1M U14 ( .A1N(strt_chk_en), .A0(strt_glitch), .B0(n7), .B1(n3), .Y(
        next_state[1]) );
  NOR2X2M U15 ( .A(n8), .B(n5), .Y(n7) );
  AOI21X2M U16 ( .A0(n6), .A1(n18), .B0(current_state[0]), .Y(n8) );
  INVX2M U17 ( .A(bit_done), .Y(n5) );
  NAND3X2M U18 ( .A(n2), .B(n4), .C(current_state[2]), .Y(n9) );
  NAND4X2M U19 ( .A(bit_cnt[3]), .B(bit_cnt[0]), .C(n16), .D(bit_done), .Y(n13) );
  NOR2X2M U20 ( .A(bit_cnt[2]), .B(bit_cnt[1]), .Y(n16) );
  NAND2X2M U21 ( .A(n10), .B(n11), .Y(next_state[2]) );
  AO21XLM U22 ( .A0(bit_done), .A1(stp_error), .B0(n9), .Y(n11) );
  AOI31X2M U23 ( .A0(n12), .A1(n18), .A2(n6), .B0(par_chk_en), .Y(n10) );
  NOR3X2M U24 ( .A(n3), .B(current_state[0]), .C(n5), .Y(deser_en) );
  NAND2X2M U25 ( .A(current_state[2]), .B(current_state[0]), .Y(n17) );
  INVX2M U26 ( .A(PAR_EN), .Y(n18) );
  BUFX2M U27 ( .A(edge_cnt_en), .Y(data_sample_en) );
  OAI211X2M U28 ( .A0(current_state[2]), .A1(n2), .B0(n3), .C0(n9), .Y(
        edge_cnt_en) );
endmodule


module UART_RX_TOP_DATA_WIDTH8 ( RX_IN, prescale, PAR_EN, PAR_TYPE, CLK, RST, 
        DATA_VALID, P_DATA, parity_error, framing_error );
  input [5:0] prescale;
  output [7:0] P_DATA;
  input RX_IN, PAR_EN, PAR_TYPE, CLK, RST;
  output DATA_VALID, parity_error, framing_error;
  wire   edge_cnt_en, bit_done, frame_end, sampled_bit, par_chk_en,
         strt_chk_en, strt_glitch, stp_chk_en, data_sample_en, deser_en, n1,
         n2;
  wire   [4:0] edge_cnt;
  wire   [3:0] bit_cnt;

  Edge_Bit_Counter edge_bit_cnt ( .edge_cnt_en(edge_cnt_en), .CLK(CLK), .RST(
        n1), .prescale(prescale), .bit_done(bit_done), .bit_cnt(bit_cnt), 
        .edge_cnt(edge_cnt) );
  Parity_Check par_chk ( .par_chk_en(par_chk_en), .sampled_bit(sampled_bit), 
        .CLK(CLK), .RST(n1), .PAR_TYPE(PAR_TYPE), .frame_end(frame_end), 
        .P_DATA(P_DATA), .par_error(parity_error) );
  Start_Check strt_chk ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .CLK(CLK), .RST(n1), .frame_end(frame_end), .strt_glitch(strt_glitch)
         );
  Stop_Check stp_chk ( .stp_chk_en(stp_chk_en), .sampled_bit(sampled_bit), 
        .CLK(CLK), .RST(n1), .frame_end(frame_end), .stp_error(framing_error)
         );
  Data_Sampling sample ( .prescale(prescale), .data_sample_en(data_sample_en), 
        .edge_cnt(edge_cnt), .RX_IN(RX_IN), .CLK(CLK), .RST(n1), .sampled_bit(
        sampled_bit) );
  Deserializer_DATA_WIDTH8 deser ( .deser_en(deser_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .P_DATA(P_DATA) );
  UART_RX_FSM fsm ( .RX_IN(RX_IN), .PAR_EN(PAR_EN), .par_error(parity_error), 
        .strt_glitch(strt_glitch), .stp_error(framing_error), .edge_cnt(
        edge_cnt), .bit_cnt(bit_cnt), .bit_done(bit_done), .CLK(CLK), .RST(n1), 
        .edge_cnt_en(edge_cnt_en), .data_sample_en(data_sample_en), 
        .par_chk_en(par_chk_en), .strt_chk_en(strt_chk_en), .stp_chk_en(
        stp_chk_en), .deser_en(deser_en), .DATA_VALID(DATA_VALID), .frame_end(
        frame_end) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART_TOP_DATA_WIDTH8 ( TX_CLK, TX_IN_V, TX_IN_P, RST, RX_CLK, prescale, 
        RX_IN_S, PAR_EN, PAR_TYPE, TX_OUT_S, TX_OUT_V, RX_OUT_P, RX_OUT_V, 
        parity_error, framing_error );
  input [7:0] TX_IN_P;
  input [5:0] prescale;
  output [7:0] RX_OUT_P;
  input TX_CLK, TX_IN_V, RST, RX_CLK, RX_IN_S, PAR_EN, PAR_TYPE;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, parity_error, framing_error;
  wire   n1, n2;

  UART_TX_TOP_DATA_WIDTH8 uart_tx ( .P_DATA(TX_IN_P), .CLK(TX_CLK), .RST(n1), 
        .DATA_VALID(TX_IN_V), .PAR_EN(PAR_EN), .PAR_TYPE(PAR_TYPE), .TX_OUT(
        TX_OUT_S), .busy(TX_OUT_V) );
  UART_RX_TOP_DATA_WIDTH8 uart_rx ( .RX_IN(RX_IN_S), .prescale(prescale), 
        .PAR_EN(PAR_EN), .PAR_TYPE(PAR_TYPE), .CLK(RX_CLK), .RST(n1), 
        .DATA_VALID(RX_OUT_V), .P_DATA(RX_OUT_P), .parity_error(parity_error), 
        .framing_error(framing_error) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module Regfile_8x16_DATA_WIDTH8_ADDR_WIDTH4 ( WrEn, RdEn, CLK, RST, WrData, 
        Address, RdData_Valid, RdData, Reg0, Reg1, Reg2, Reg3 );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] Reg0;
  output [7:0] Reg1;
  output [7:0] Reg2;
  output [7:0] Reg3;
  input WrEn, RdEn, CLK, RST;
  output RdData_Valid;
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
         \Reg_File[4][0] , N35, N36, N37, N38, N39, N40, N41, N42, N59, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112, n113, n114, n115, n116, n117, n118,
         n119, n120, n121, n122, n123, n124, n125, n126, n127, n128, n129,
         n130, n131, n132, n133, n134, n135, n136, n137, n138, n139, n140,
         n141, n142, n143, n144, n145, n146, n147, n148, n149, n150, n151,
         n152, n153, n154, n155, n156, n157, n158, n159, n160, n161, n162,
         n163, n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n1,
         n2, n3, n4, n5, n6, n7, n8, n9, n10, n174, n175, n176, n177, n178,
         n179, n180, n181, n182, n183, n184, n185, n186, n187, n188, n189,
         n190, n191, n192, n193, n194, n195, n196, n197, n198, n199, n200,
         n201, n202, n203, n204, n205, n206, n207, n208, n209, n210, n211,
         n212, n213, n214, n215, n216, n217, n218, n219, n220, n221, n222,
         n223, n224;
  assign N10 = Address[0];
  assign N11 = Address[1];
  assign N12 = Address[2];
  assign N13 = Address[3];

  DFFRQX2M \RdData_reg[7]  ( .D(n45), .CK(CLK), .RN(n202), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n44), .CK(CLK), .RN(n202), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n43), .CK(CLK), .RN(n202), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n42), .CK(CLK), .RN(n202), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n41), .CK(CLK), .RN(n202), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n40), .CK(CLK), .RN(n202), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n39), .CK(CLK), .RN(n202), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n38), .CK(CLK), .RN(n202), .Q(RdData[0]) );
  DFFSQX2M \Reg_File_reg[3][5]  ( .D(n75), .CK(CLK), .SN(n202), .Q(Reg3[5]) );
  DFFRQX2M \Reg_File_reg[13][7]  ( .D(n157), .CK(CLK), .RN(n210), .Q(
        \Reg_File[13][7] ) );
  DFFRQX2M \Reg_File_reg[13][6]  ( .D(n156), .CK(CLK), .RN(n210), .Q(
        \Reg_File[13][6] ) );
  DFFRQX2M \Reg_File_reg[13][5]  ( .D(n155), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][5] ) );
  DFFRQX2M \Reg_File_reg[13][4]  ( .D(n154), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][4] ) );
  DFFRQX2M \Reg_File_reg[13][3]  ( .D(n153), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][3] ) );
  DFFRQX2M \Reg_File_reg[13][2]  ( .D(n152), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][2] ) );
  DFFRQX2M \Reg_File_reg[13][1]  ( .D(n151), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][1] ) );
  DFFRQX2M \Reg_File_reg[13][0]  ( .D(n150), .CK(CLK), .RN(n209), .Q(
        \Reg_File[13][0] ) );
  DFFRQX2M \Reg_File_reg[9][7]  ( .D(n125), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][7] ) );
  DFFRQX2M \Reg_File_reg[9][6]  ( .D(n124), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][6] ) );
  DFFRQX2M \Reg_File_reg[9][5]  ( .D(n123), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][5] ) );
  DFFRQX2M \Reg_File_reg[9][4]  ( .D(n122), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][4] ) );
  DFFRQX2M \Reg_File_reg[9][3]  ( .D(n121), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][3] ) );
  DFFRQX2M \Reg_File_reg[9][2]  ( .D(n120), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][2] ) );
  DFFRQX2M \Reg_File_reg[9][1]  ( .D(n119), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][1] ) );
  DFFRQX2M \Reg_File_reg[9][0]  ( .D(n118), .CK(CLK), .RN(n207), .Q(
        \Reg_File[9][0] ) );
  DFFRQX2M \Reg_File_reg[5][7]  ( .D(n93), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][7] ) );
  DFFRQX2M \Reg_File_reg[5][6]  ( .D(n92), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][6] ) );
  DFFRQX2M \Reg_File_reg[5][5]  ( .D(n91), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][5] ) );
  DFFRQX2M \Reg_File_reg[5][4]  ( .D(n90), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][4] ) );
  DFFRQX2M \Reg_File_reg[5][3]  ( .D(n89), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][3] ) );
  DFFRQX2M \Reg_File_reg[5][2]  ( .D(n88), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][2] ) );
  DFFRQX2M \Reg_File_reg[5][1]  ( .D(n87), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][1] ) );
  DFFRQX2M \Reg_File_reg[5][0]  ( .D(n86), .CK(CLK), .RN(n205), .Q(
        \Reg_File[5][0] ) );
  DFFRQX2M \Reg_File_reg[15][7]  ( .D(n173), .CK(CLK), .RN(n202), .Q(
        \Reg_File[15][7] ) );
  DFFRQX2M \Reg_File_reg[15][6]  ( .D(n172), .CK(CLK), .RN(n211), .Q(
        \Reg_File[15][6] ) );
  DFFRQX2M \Reg_File_reg[15][5]  ( .D(n171), .CK(CLK), .RN(n211), .Q(
        \Reg_File[15][5] ) );
  DFFRQX2M \Reg_File_reg[15][4]  ( .D(n170), .CK(CLK), .RN(n210), .Q(
        \Reg_File[15][4] ) );
  DFFRQX2M \Reg_File_reg[15][3]  ( .D(n169), .CK(CLK), .RN(n210), .Q(
        \Reg_File[15][3] ) );
  DFFRQX2M \Reg_File_reg[15][2]  ( .D(n168), .CK(CLK), .RN(n210), .Q(
        \Reg_File[15][2] ) );
  DFFRQX2M \Reg_File_reg[15][1]  ( .D(n167), .CK(CLK), .RN(n210), .Q(
        \Reg_File[15][1] ) );
  DFFRQX2M \Reg_File_reg[15][0]  ( .D(n166), .CK(CLK), .RN(n210), .Q(
        \Reg_File[15][0] ) );
  DFFRQX2M \Reg_File_reg[11][7]  ( .D(n141), .CK(CLK), .RN(n209), .Q(
        \Reg_File[11][7] ) );
  DFFRQX2M \Reg_File_reg[11][6]  ( .D(n140), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][6] ) );
  DFFRQX2M \Reg_File_reg[11][5]  ( .D(n139), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][5] ) );
  DFFRQX2M \Reg_File_reg[11][4]  ( .D(n138), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][4] ) );
  DFFRQX2M \Reg_File_reg[11][3]  ( .D(n137), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][3] ) );
  DFFRQX2M \Reg_File_reg[11][2]  ( .D(n136), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][2] ) );
  DFFRQX2M \Reg_File_reg[11][1]  ( .D(n135), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][1] ) );
  DFFRQX2M \Reg_File_reg[11][0]  ( .D(n134), .CK(CLK), .RN(n208), .Q(
        \Reg_File[11][0] ) );
  DFFRQX2M \Reg_File_reg[7][7]  ( .D(n109), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][7] ) );
  DFFRQX2M \Reg_File_reg[7][6]  ( .D(n108), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][6] ) );
  DFFRQX2M \Reg_File_reg[7][5]  ( .D(n107), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][5] ) );
  DFFRQX2M \Reg_File_reg[7][4]  ( .D(n106), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][4] ) );
  DFFRQX2M \Reg_File_reg[7][3]  ( .D(n105), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][3] ) );
  DFFRQX2M \Reg_File_reg[7][2]  ( .D(n104), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][2] ) );
  DFFRQX2M \Reg_File_reg[7][1]  ( .D(n103), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][1] ) );
  DFFRQX2M \Reg_File_reg[7][0]  ( .D(n102), .CK(CLK), .RN(n206), .Q(
        \Reg_File[7][0] ) );
  DFFRQX2M \Reg_File_reg[14][7]  ( .D(n165), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][7] ) );
  DFFRQX2M \Reg_File_reg[14][6]  ( .D(n164), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][6] ) );
  DFFRQX2M \Reg_File_reg[14][5]  ( .D(n163), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][5] ) );
  DFFRQX2M \Reg_File_reg[14][4]  ( .D(n162), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][4] ) );
  DFFRQX2M \Reg_File_reg[14][3]  ( .D(n161), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][3] ) );
  DFFRQX2M \Reg_File_reg[14][2]  ( .D(n160), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][2] ) );
  DFFRQX2M \Reg_File_reg[14][1]  ( .D(n159), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][1] ) );
  DFFRQX2M \Reg_File_reg[14][0]  ( .D(n158), .CK(CLK), .RN(n210), .Q(
        \Reg_File[14][0] ) );
  DFFRQX2M \Reg_File_reg[10][7]  ( .D(n133), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][7] ) );
  DFFRQX2M \Reg_File_reg[10][6]  ( .D(n132), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][6] ) );
  DFFRQX2M \Reg_File_reg[10][5]  ( .D(n131), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][5] ) );
  DFFRQX2M \Reg_File_reg[10][4]  ( .D(n130), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][4] ) );
  DFFRQX2M \Reg_File_reg[10][3]  ( .D(n129), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][3] ) );
  DFFRQX2M \Reg_File_reg[10][2]  ( .D(n128), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][2] ) );
  DFFRQX2M \Reg_File_reg[10][1]  ( .D(n127), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][1] ) );
  DFFRQX2M \Reg_File_reg[10][0]  ( .D(n126), .CK(CLK), .RN(n208), .Q(
        \Reg_File[10][0] ) );
  DFFRQX2M \Reg_File_reg[6][2]  ( .D(n96), .CK(CLK), .RN(n205), .Q(
        \Reg_File[6][2] ) );
  DFFRQX2M \Reg_File_reg[6][1]  ( .D(n95), .CK(CLK), .RN(n205), .Q(
        \Reg_File[6][1] ) );
  DFFRQX2M \Reg_File_reg[6][0]  ( .D(n94), .CK(CLK), .RN(n205), .Q(
        \Reg_File[6][0] ) );
  DFFRQX2M \Reg_File_reg[12][7]  ( .D(n149), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][7] ) );
  DFFRQX2M \Reg_File_reg[12][6]  ( .D(n148), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][6] ) );
  DFFRQX2M \Reg_File_reg[12][5]  ( .D(n147), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][5] ) );
  DFFRQX2M \Reg_File_reg[12][4]  ( .D(n146), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][4] ) );
  DFFRQX2M \Reg_File_reg[12][3]  ( .D(n145), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][3] ) );
  DFFRQX2M \Reg_File_reg[12][2]  ( .D(n144), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][2] ) );
  DFFRQX2M \Reg_File_reg[12][1]  ( .D(n143), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][1] ) );
  DFFRQX2M \Reg_File_reg[12][0]  ( .D(n142), .CK(CLK), .RN(n209), .Q(
        \Reg_File[12][0] ) );
  DFFRQX2M \Reg_File_reg[8][7]  ( .D(n117), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][7] ) );
  DFFRQX2M \Reg_File_reg[8][6]  ( .D(n116), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][6] ) );
  DFFRQX2M \Reg_File_reg[8][5]  ( .D(n115), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][5] ) );
  DFFRQX2M \Reg_File_reg[8][4]  ( .D(n114), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][4] ) );
  DFFRQX2M \Reg_File_reg[8][3]  ( .D(n113), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][3] ) );
  DFFRQX2M \Reg_File_reg[8][2]  ( .D(n112), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][2] ) );
  DFFRQX2M \Reg_File_reg[8][1]  ( .D(n111), .CK(CLK), .RN(n207), .Q(
        \Reg_File[8][1] ) );
  DFFRQX2M \Reg_File_reg[8][0]  ( .D(n110), .CK(CLK), .RN(n206), .Q(
        \Reg_File[8][0] ) );
  DFFRQX2M \Reg_File_reg[4][7]  ( .D(n85), .CK(CLK), .RN(n205), .Q(
        \Reg_File[4][7] ) );
  DFFRQX2M \Reg_File_reg[4][6]  ( .D(n84), .CK(CLK), .RN(n205), .Q(
        \Reg_File[4][6] ) );
  DFFRQX2M \Reg_File_reg[4][5]  ( .D(n83), .CK(CLK), .RN(n205), .Q(
        \Reg_File[4][5] ) );
  DFFRQX2M \Reg_File_reg[4][4]  ( .D(n82), .CK(CLK), .RN(n205), .Q(
        \Reg_File[4][4] ) );
  DFFRQX2M \Reg_File_reg[4][3]  ( .D(n81), .CK(CLK), .RN(n204), .Q(
        \Reg_File[4][3] ) );
  DFFRQX2M \Reg_File_reg[4][2]  ( .D(n80), .CK(CLK), .RN(n204), .Q(
        \Reg_File[4][2] ) );
  DFFRQX2M \Reg_File_reg[4][1]  ( .D(n79), .CK(CLK), .RN(n204), .Q(
        \Reg_File[4][1] ) );
  DFFRQX2M \Reg_File_reg[4][0]  ( .D(n78), .CK(CLK), .RN(n204), .Q(
        \Reg_File[4][0] ) );
  DFFRQX2M \Reg_File_reg[3][0]  ( .D(n70), .CK(CLK), .RN(n204), .Q(Reg3[0]) );
  DFFRQX2M \Reg_File_reg[3][2]  ( .D(n72), .CK(CLK), .RN(n204), .Q(Reg3[2]) );
  DFFRQX2M \Reg_File_reg[3][3]  ( .D(n73), .CK(CLK), .RN(n204), .Q(Reg3[3]) );
  DFFRQX2M \Reg_File_reg[3][4]  ( .D(n74), .CK(CLK), .RN(n204), .Q(Reg3[4]) );
  DFFRQX2M \Reg_File_reg[3][7]  ( .D(n77), .CK(CLK), .RN(n204), .Q(Reg3[7]) );
  DFFRQX2M \Reg_File_reg[3][6]  ( .D(n76), .CK(CLK), .RN(n204), .Q(Reg3[6]) );
  DFFRQX2M \Reg_File_reg[3][1]  ( .D(n71), .CK(CLK), .RN(n204), .Q(Reg3[1]) );
  DFFSQX2M \Reg_File_reg[2][7]  ( .D(n69), .CK(CLK), .SN(n202), .Q(Reg2[7]) );
  DFFRQX2M \Reg_File_reg[1][1]  ( .D(n55), .CK(CLK), .RN(n203), .Q(Reg1[1]) );
  DFFRQX2M \Reg_File_reg[0][5]  ( .D(n51), .CK(CLK), .RN(n203), .Q(Reg0[5]) );
  DFFRQX2M \Reg_File_reg[1][7]  ( .D(n61), .CK(CLK), .RN(n203), .Q(Reg1[7]) );
  DFFRQX2M \Reg_File_reg[1][2]  ( .D(n56), .CK(CLK), .RN(n203), .Q(Reg1[2]) );
  DFFRQX2M \Reg_File_reg[1][3]  ( .D(n57), .CK(CLK), .RN(n203), .Q(Reg1[3]) );
  DFFRQX2M \Reg_File_reg[1][4]  ( .D(n58), .CK(CLK), .RN(n203), .Q(Reg1[4]) );
  DFFRQX2M \Reg_File_reg[0][3]  ( .D(n49), .CK(CLK), .RN(n203), .Q(Reg0[3]) );
  DFFRQX2M \Reg_File_reg[0][2]  ( .D(n48), .CK(CLK), .RN(n202), .Q(Reg0[2]) );
  DFFRQX2M \Reg_File_reg[1][5]  ( .D(n59), .CK(CLK), .RN(n203), .Q(Reg1[5]) );
  DFFRQX2M \Reg_File_reg[0][4]  ( .D(n50), .CK(CLK), .RN(n202), .Q(Reg0[4]) );
  DFFRQX2M \Reg_File_reg[0][0]  ( .D(n46), .CK(CLK), .RN(n202), .Q(Reg0[0]) );
  DFFRQX2M \Reg_File_reg[0][1]  ( .D(n47), .CK(CLK), .RN(n202), .Q(Reg0[1]) );
  DFFRQX2M \Reg_File_reg[0][7]  ( .D(n53), .CK(CLK), .RN(n203), .Q(Reg0[7]) );
  DFFRQX1M \Reg_File_reg[1][6]  ( .D(n60), .CK(CLK), .RN(RST), .Q(Reg1[6]) );
  DFFRQX1M RdData_Valid_reg ( .D(N59), .CK(CLK), .RN(n206), .Q(RdData_Valid)
         );
  DFFRQX1M \Reg_File_reg[0][6]  ( .D(n52), .CK(CLK), .RN(n203), .Q(Reg0[6]) );
  DFFRQX1M \Reg_File_reg[1][0]  ( .D(n54), .CK(CLK), .RN(n203), .Q(Reg1[0]) );
  DFFRQX1M \Reg_File_reg[2][6]  ( .D(n68), .CK(CLK), .RN(n204), .Q(Reg2[6]) );
  DFFRQX1M \Reg_File_reg[2][5]  ( .D(n67), .CK(CLK), .RN(n204), .Q(Reg2[5]) );
  DFFRQX1M \Reg_File_reg[2][4]  ( .D(n66), .CK(CLK), .RN(n204), .Q(Reg2[4]) );
  DFFRQX1M \Reg_File_reg[2][3]  ( .D(n65), .CK(CLK), .RN(n203), .Q(Reg2[3]) );
  DFFRQX1M \Reg_File_reg[2][2]  ( .D(n64), .CK(CLK), .RN(n204), .Q(Reg2[2]) );
  DFFRQX1M \Reg_File_reg[2][1]  ( .D(n63), .CK(CLK), .RN(n203), .Q(Reg2[1]) );
  DFFRQX1M \Reg_File_reg[2][0]  ( .D(n62), .CK(CLK), .RN(n203), .Q(Reg2[0]) );
  DFFRQX1M \Reg_File_reg[6][7]  ( .D(n101), .CK(CLK), .RN(n206), .Q(
        \Reg_File[6][7] ) );
  DFFRQX1M \Reg_File_reg[6][6]  ( .D(n100), .CK(CLK), .RN(n206), .Q(
        \Reg_File[6][6] ) );
  DFFRQX1M \Reg_File_reg[6][5]  ( .D(n99), .CK(CLK), .RN(n206), .Q(
        \Reg_File[6][5] ) );
  DFFRQX1M \Reg_File_reg[6][4]  ( .D(n98), .CK(CLK), .RN(n206), .Q(
        \Reg_File[6][4] ) );
  DFFRQX1M \Reg_File_reg[6][3]  ( .D(n97), .CK(CLK), .RN(n206), .Q(
        \Reg_File[6][3] ) );
  MX4XLM U3 ( .A(Reg0[1]), .B(Reg1[1]), .C(Reg2[1]), .D(Reg3[1]), .S0(n198), 
        .S1(n197), .Y(n8) );
  MX4XLM U4 ( .A(Reg0[2]), .B(Reg1[2]), .C(Reg2[2]), .D(Reg3[2]), .S0(n198), 
        .S1(N11), .Y(n175) );
  MX4XLM U5 ( .A(Reg0[3]), .B(Reg1[3]), .C(Reg2[3]), .D(Reg3[3]), .S0(n198), 
        .S1(N11), .Y(n179) );
  MX4XLM U6 ( .A(Reg0[4]), .B(Reg1[4]), .C(Reg2[4]), .D(Reg3[4]), .S0(n199), 
        .S1(N11), .Y(n183) );
  MX4XLM U7 ( .A(Reg0[5]), .B(Reg1[5]), .C(Reg2[5]), .D(Reg3[5]), .S0(n199), 
        .S1(N11), .Y(n187) );
  MX4XLM U8 ( .A(Reg0[6]), .B(Reg1[6]), .C(Reg2[6]), .D(Reg3[6]), .S0(n199), 
        .S1(N11), .Y(n191) );
  MX4XLM U9 ( .A(Reg0[7]), .B(Reg1[7]), .C(Reg2[7]), .D(Reg3[7]), .S0(n199), 
        .S1(N11), .Y(n195) );
  OAI2BB2XLM U10 ( .B0(n12), .B1(n222), .A0N(Reg0[0]), .A1N(n12), .Y(n46) );
  OAI2BB2XLM U11 ( .B0(n12), .B1(n221), .A0N(Reg0[1]), .A1N(n12), .Y(n47) );
  OAI2BB2XLM U12 ( .B0(n12), .B1(n220), .A0N(Reg0[2]), .A1N(n12), .Y(n48) );
  OAI2BB2XLM U13 ( .B0(n12), .B1(n219), .A0N(Reg0[3]), .A1N(n12), .Y(n49) );
  OAI2BB2XLM U14 ( .B0(n12), .B1(n218), .A0N(Reg0[4]), .A1N(n12), .Y(n50) );
  OAI2BB2XLM U15 ( .B0(n12), .B1(n224), .A0N(Reg0[5]), .A1N(n12), .Y(n51) );
  OAI2BB2XLM U16 ( .B0(n12), .B1(n223), .A0N(Reg0[7]), .A1N(n12), .Y(n53) );
  OAI2BB2XLM U17 ( .B0(n221), .B1(n15), .A0N(Reg1[1]), .A1N(n15), .Y(n55) );
  OAI2BB2XLM U18 ( .B0(n220), .B1(n15), .A0N(Reg1[2]), .A1N(n15), .Y(n56) );
  OAI2BB2XLM U19 ( .B0(n219), .B1(n15), .A0N(Reg1[3]), .A1N(n15), .Y(n57) );
  OAI2BB2XLM U20 ( .B0(n218), .B1(n15), .A0N(Reg1[4]), .A1N(n15), .Y(n58) );
  OAI2BB2XLM U21 ( .B0(n224), .B1(n15), .A0N(Reg1[5]), .A1N(n15), .Y(n59) );
  OAI2BB2XLM U22 ( .B0(n217), .B1(n15), .A0N(Reg1[6]), .A1N(n15), .Y(n60) );
  OAI2BB2XLM U23 ( .B0(n223), .B1(n15), .A0N(Reg1[7]), .A1N(n15), .Y(n61) );
  MX4XLM U24 ( .A(Reg0[0]), .B(Reg1[0]), .C(Reg2[0]), .D(Reg3[0]), .S0(n199), 
        .S1(n197), .Y(n4) );
  NOR2X2M U25 ( .A(n201), .B(N12), .Y(n18) );
  NOR2X2M U26 ( .A(n197), .B(N12), .Y(n13) );
  NOR2BX2M U27 ( .AN(N12), .B(n197), .Y(n21) );
  NOR2BX2M U28 ( .AN(N12), .B(n201), .Y(n24) );
  INVX2M U29 ( .A(WrData[0]), .Y(n222) );
  INVX2M U30 ( .A(WrData[1]), .Y(n221) );
  INVX2M U31 ( .A(WrData[2]), .Y(n220) );
  INVX2M U32 ( .A(WrData[3]), .Y(n219) );
  INVX2M U33 ( .A(WrData[4]), .Y(n218) );
  INVX2M U34 ( .A(WrData[6]), .Y(n217) );
  INVX2M U35 ( .A(n200), .Y(n198) );
  INVX2M U36 ( .A(n196), .Y(n197) );
  INVX2M U37 ( .A(n200), .Y(n199) );
  BUFX2M U38 ( .A(n201), .Y(n196) );
  BUFX2M U39 ( .A(n216), .Y(n202) );
  BUFX2M U40 ( .A(n216), .Y(n203) );
  BUFX2M U41 ( .A(n215), .Y(n204) );
  BUFX2M U42 ( .A(n215), .Y(n205) );
  BUFX2M U43 ( .A(n214), .Y(n206) );
  BUFX2M U44 ( .A(n214), .Y(n207) );
  BUFX2M U45 ( .A(n213), .Y(n208) );
  BUFX2M U46 ( .A(n213), .Y(n209) );
  BUFX2M U47 ( .A(n212), .Y(n210) );
  BUFX2M U48 ( .A(n212), .Y(n211) );
  NOR2BX2M U49 ( .AN(n25), .B(n198), .Y(n14) );
  NOR2BX2M U50 ( .AN(n25), .B(n200), .Y(n16) );
  NOR2BX2M U51 ( .AN(n36), .B(n198), .Y(n28) );
  NOR2BX2M U52 ( .AN(n36), .B(n200), .Y(n30) );
  NAND2X2M U53 ( .A(n16), .B(n13), .Y(n15) );
  NAND2X2M U54 ( .A(n28), .B(n13), .Y(n27) );
  NAND2X2M U55 ( .A(n30), .B(n13), .Y(n29) );
  NAND2X2M U56 ( .A(n28), .B(n18), .Y(n31) );
  NAND2X2M U57 ( .A(n30), .B(n18), .Y(n32) );
  NAND2X2M U58 ( .A(n18), .B(n14), .Y(n17) );
  NAND2X2M U59 ( .A(n18), .B(n16), .Y(n19) );
  NAND2X2M U60 ( .A(n21), .B(n14), .Y(n20) );
  NAND2X2M U61 ( .A(n21), .B(n16), .Y(n22) );
  NAND2X2M U62 ( .A(n24), .B(n14), .Y(n23) );
  NAND2X2M U63 ( .A(n24), .B(n16), .Y(n26) );
  NAND2X2M U64 ( .A(n28), .B(n21), .Y(n33) );
  NAND2X2M U65 ( .A(n30), .B(n21), .Y(n34) );
  NAND2X2M U66 ( .A(n28), .B(n24), .Y(n35) );
  NAND2X2M U67 ( .A(n30), .B(n24), .Y(n37) );
  NAND2X2M U68 ( .A(n13), .B(n14), .Y(n12) );
  BUFX2M U69 ( .A(RST), .Y(n215) );
  BUFX2M U70 ( .A(RST), .Y(n214) );
  BUFX2M U71 ( .A(RST), .Y(n213) );
  BUFX2M U72 ( .A(RST), .Y(n212) );
  BUFX2M U73 ( .A(RST), .Y(n216) );
  MX4X1M U74 ( .A(\Reg_File[4][0] ), .B(\Reg_File[5][0] ), .C(\Reg_File[6][0] ), .D(\Reg_File[7][0] ), .S0(N10), .S1(n197), .Y(n3) );
  MX4X1M U75 ( .A(\Reg_File[4][1] ), .B(\Reg_File[5][1] ), .C(\Reg_File[6][1] ), .D(\Reg_File[7][1] ), .S0(n198), .S1(n197), .Y(n7) );
  MX4X1M U76 ( .A(\Reg_File[4][2] ), .B(\Reg_File[5][2] ), .C(\Reg_File[6][2] ), .D(\Reg_File[7][2] ), .S0(n198), .S1(N11), .Y(n174) );
  MX4X1M U77 ( .A(\Reg_File[4][3] ), .B(\Reg_File[5][3] ), .C(\Reg_File[6][3] ), .D(\Reg_File[7][3] ), .S0(n198), .S1(N11), .Y(n178) );
  MX4X1M U78 ( .A(\Reg_File[4][4] ), .B(\Reg_File[5][4] ), .C(\Reg_File[6][4] ), .D(\Reg_File[7][4] ), .S0(n198), .S1(N11), .Y(n182) );
  MX4X1M U79 ( .A(\Reg_File[4][5] ), .B(\Reg_File[5][5] ), .C(\Reg_File[6][5] ), .D(\Reg_File[7][5] ), .S0(n199), .S1(N11), .Y(n186) );
  MX4X1M U80 ( .A(\Reg_File[4][6] ), .B(\Reg_File[5][6] ), .C(\Reg_File[6][6] ), .D(\Reg_File[7][6] ), .S0(n199), .S1(N11), .Y(n190) );
  MX4X1M U81 ( .A(\Reg_File[4][7] ), .B(\Reg_File[5][7] ), .C(\Reg_File[6][7] ), .D(\Reg_File[7][7] ), .S0(n199), .S1(N11), .Y(n194) );
  MX4X1M U82 ( .A(\Reg_File[12][0] ), .B(\Reg_File[13][0] ), .C(
        \Reg_File[14][0] ), .D(\Reg_File[15][0] ), .S0(n198), .S1(n197), .Y(n1) );
  MX4X1M U83 ( .A(\Reg_File[12][2] ), .B(\Reg_File[13][2] ), .C(
        \Reg_File[14][2] ), .D(\Reg_File[15][2] ), .S0(n198), .S1(n197), .Y(n9) );
  MX4X1M U84 ( .A(\Reg_File[12][3] ), .B(\Reg_File[13][3] ), .C(
        \Reg_File[14][3] ), .D(\Reg_File[15][3] ), .S0(n198), .S1(N11), .Y(
        n176) );
  MX4X1M U85 ( .A(\Reg_File[12][4] ), .B(\Reg_File[13][4] ), .C(
        \Reg_File[14][4] ), .D(\Reg_File[15][4] ), .S0(n198), .S1(N11), .Y(
        n180) );
  MX4X1M U86 ( .A(\Reg_File[12][5] ), .B(\Reg_File[13][5] ), .C(
        \Reg_File[14][5] ), .D(\Reg_File[15][5] ), .S0(n199), .S1(n197), .Y(
        n184) );
  MX4X1M U87 ( .A(\Reg_File[12][6] ), .B(\Reg_File[13][6] ), .C(
        \Reg_File[14][6] ), .D(\Reg_File[15][6] ), .S0(n199), .S1(n197), .Y(
        n188) );
  MX4X1M U88 ( .A(\Reg_File[12][7] ), .B(\Reg_File[13][7] ), .C(
        \Reg_File[14][7] ), .D(\Reg_File[15][7] ), .S0(n199), .S1(n197), .Y(
        n192) );
  AO22X1M U89 ( .A0(RdData[0]), .A1(n11), .B0(N42), .B1(N59), .Y(n38) );
  MX4X1M U90 ( .A(n4), .B(n2), .C(n3), .D(n1), .S0(N13), .S1(N12), .Y(N42) );
  MX4X1M U91 ( .A(\Reg_File[8][0] ), .B(\Reg_File[9][0] ), .C(
        \Reg_File[10][0] ), .D(\Reg_File[11][0] ), .S0(N10), .S1(n197), .Y(n2)
         );
  AO22X1M U92 ( .A0(RdData[1]), .A1(n11), .B0(N41), .B1(N59), .Y(n39) );
  MX4X1M U93 ( .A(n8), .B(n6), .C(n7), .D(n5), .S0(N13), .S1(N12), .Y(N41) );
  MX4X1M U94 ( .A(\Reg_File[8][1] ), .B(\Reg_File[9][1] ), .C(
        \Reg_File[10][1] ), .D(\Reg_File[11][1] ), .S0(N10), .S1(n197), .Y(n6)
         );
  MX4X1M U95 ( .A(\Reg_File[12][1] ), .B(\Reg_File[13][1] ), .C(
        \Reg_File[14][1] ), .D(\Reg_File[15][1] ), .S0(n198), .S1(n197), .Y(n5) );
  AO22X1M U96 ( .A0(RdData[2]), .A1(n11), .B0(N40), .B1(N59), .Y(n40) );
  MX4X1M U97 ( .A(n175), .B(n10), .C(n174), .D(n9), .S0(N13), .S1(N12), .Y(N40) );
  MX4X1M U98 ( .A(\Reg_File[8][2] ), .B(\Reg_File[9][2] ), .C(
        \Reg_File[10][2] ), .D(\Reg_File[11][2] ), .S0(n198), .S1(N11), .Y(n10) );
  AO22X1M U99 ( .A0(RdData[3]), .A1(n11), .B0(N39), .B1(N59), .Y(n41) );
  MX4X1M U100 ( .A(n179), .B(n177), .C(n178), .D(n176), .S0(N13), .S1(N12), 
        .Y(N39) );
  MX4X1M U101 ( .A(\Reg_File[8][3] ), .B(\Reg_File[9][3] ), .C(
        \Reg_File[10][3] ), .D(\Reg_File[11][3] ), .S0(n198), .S1(N11), .Y(
        n177) );
  AO22X1M U102 ( .A0(RdData[4]), .A1(n11), .B0(N38), .B1(N59), .Y(n42) );
  MX4X1M U103 ( .A(n183), .B(n181), .C(n182), .D(n180), .S0(N13), .S1(N12), 
        .Y(N38) );
  MX4X1M U104 ( .A(\Reg_File[8][4] ), .B(\Reg_File[9][4] ), .C(
        \Reg_File[10][4] ), .D(\Reg_File[11][4] ), .S0(n198), .S1(N11), .Y(
        n181) );
  AO22X1M U105 ( .A0(RdData[5]), .A1(n11), .B0(N37), .B1(N59), .Y(n43) );
  MX4X1M U106 ( .A(n187), .B(n185), .C(n186), .D(n184), .S0(N13), .S1(N12), 
        .Y(N37) );
  MX4X1M U107 ( .A(\Reg_File[8][5] ), .B(\Reg_File[9][5] ), .C(
        \Reg_File[10][5] ), .D(\Reg_File[11][5] ), .S0(n199), .S1(N11), .Y(
        n185) );
  AO22X1M U108 ( .A0(RdData[6]), .A1(n11), .B0(N36), .B1(N59), .Y(n44) );
  MX4X1M U109 ( .A(n191), .B(n189), .C(n190), .D(n188), .S0(N13), .S1(N12), 
        .Y(N36) );
  MX4X1M U110 ( .A(\Reg_File[8][6] ), .B(\Reg_File[9][6] ), .C(
        \Reg_File[10][6] ), .D(\Reg_File[11][6] ), .S0(n199), .S1(N11), .Y(
        n189) );
  AO22X1M U111 ( .A0(RdData[7]), .A1(n11), .B0(N35), .B1(N59), .Y(n45) );
  MX4X1M U112 ( .A(n195), .B(n193), .C(n194), .D(n192), .S0(N13), .S1(N12), 
        .Y(N35) );
  MX4X1M U113 ( .A(\Reg_File[8][7] ), .B(\Reg_File[9][7] ), .C(
        \Reg_File[10][7] ), .D(\Reg_File[11][7] ), .S0(n199), .S1(N11), .Y(
        n193) );
  INVX2M U114 ( .A(N10), .Y(n200) );
  NOR2BX2M U115 ( .AN(WrEn), .B(RdEn), .Y(n11) );
  NOR2BX2M U116 ( .AN(RdEn), .B(WrEn), .Y(N59) );
  INVX2M U117 ( .A(WrData[5]), .Y(n224) );
  INVX2M U118 ( .A(WrData[7]), .Y(n223) );
  OAI2BB2X1M U119 ( .B0(n12), .B1(n217), .A0N(Reg0[6]), .A1N(n12), .Y(n52) );
  OAI2BB2X1M U120 ( .B0(n222), .B1(n15), .A0N(Reg1[0]), .A1N(n15), .Y(n54) );
  OAI2BB2X1M U121 ( .B0(n222), .B1(n20), .A0N(\Reg_File[4][0] ), .A1N(n20), 
        .Y(n78) );
  OAI2BB2X1M U122 ( .B0(n221), .B1(n20), .A0N(\Reg_File[4][1] ), .A1N(n20), 
        .Y(n79) );
  OAI2BB2X1M U123 ( .B0(n220), .B1(n20), .A0N(\Reg_File[4][2] ), .A1N(n20), 
        .Y(n80) );
  OAI2BB2X1M U124 ( .B0(n219), .B1(n20), .A0N(\Reg_File[4][3] ), .A1N(n20), 
        .Y(n81) );
  OAI2BB2X1M U125 ( .B0(n218), .B1(n20), .A0N(\Reg_File[4][4] ), .A1N(n20), 
        .Y(n82) );
  OAI2BB2X1M U126 ( .B0(n224), .B1(n20), .A0N(\Reg_File[4][5] ), .A1N(n20), 
        .Y(n83) );
  OAI2BB2X1M U127 ( .B0(n217), .B1(n20), .A0N(\Reg_File[4][6] ), .A1N(n20), 
        .Y(n84) );
  OAI2BB2X1M U128 ( .B0(n223), .B1(n20), .A0N(\Reg_File[4][7] ), .A1N(n20), 
        .Y(n85) );
  OAI2BB2X1M U129 ( .B0(n222), .B1(n22), .A0N(\Reg_File[5][0] ), .A1N(n22), 
        .Y(n86) );
  OAI2BB2X1M U130 ( .B0(n221), .B1(n22), .A0N(\Reg_File[5][1] ), .A1N(n22), 
        .Y(n87) );
  OAI2BB2X1M U131 ( .B0(n220), .B1(n22), .A0N(\Reg_File[5][2] ), .A1N(n22), 
        .Y(n88) );
  OAI2BB2X1M U132 ( .B0(n219), .B1(n22), .A0N(\Reg_File[5][3] ), .A1N(n22), 
        .Y(n89) );
  OAI2BB2X1M U133 ( .B0(n218), .B1(n22), .A0N(\Reg_File[5][4] ), .A1N(n22), 
        .Y(n90) );
  OAI2BB2X1M U134 ( .B0(n224), .B1(n22), .A0N(\Reg_File[5][5] ), .A1N(n22), 
        .Y(n91) );
  OAI2BB2X1M U135 ( .B0(n217), .B1(n22), .A0N(\Reg_File[5][6] ), .A1N(n22), 
        .Y(n92) );
  OAI2BB2X1M U136 ( .B0(n223), .B1(n22), .A0N(\Reg_File[5][7] ), .A1N(n22), 
        .Y(n93) );
  OAI2BB2X1M U137 ( .B0(n222), .B1(n23), .A0N(\Reg_File[6][0] ), .A1N(n23), 
        .Y(n94) );
  OAI2BB2X1M U138 ( .B0(n221), .B1(n23), .A0N(\Reg_File[6][1] ), .A1N(n23), 
        .Y(n95) );
  OAI2BB2X1M U139 ( .B0(n220), .B1(n23), .A0N(\Reg_File[6][2] ), .A1N(n23), 
        .Y(n96) );
  OAI2BB2X1M U140 ( .B0(n219), .B1(n23), .A0N(\Reg_File[6][3] ), .A1N(n23), 
        .Y(n97) );
  OAI2BB2X1M U141 ( .B0(n218), .B1(n23), .A0N(\Reg_File[6][4] ), .A1N(n23), 
        .Y(n98) );
  OAI2BB2X1M U142 ( .B0(n224), .B1(n23), .A0N(\Reg_File[6][5] ), .A1N(n23), 
        .Y(n99) );
  OAI2BB2X1M U143 ( .B0(n217), .B1(n23), .A0N(\Reg_File[6][6] ), .A1N(n23), 
        .Y(n100) );
  OAI2BB2X1M U144 ( .B0(n223), .B1(n23), .A0N(\Reg_File[6][7] ), .A1N(n23), 
        .Y(n101) );
  OAI2BB2X1M U145 ( .B0(n222), .B1(n26), .A0N(\Reg_File[7][0] ), .A1N(n26), 
        .Y(n102) );
  OAI2BB2X1M U146 ( .B0(n221), .B1(n26), .A0N(\Reg_File[7][1] ), .A1N(n26), 
        .Y(n103) );
  OAI2BB2X1M U147 ( .B0(n220), .B1(n26), .A0N(\Reg_File[7][2] ), .A1N(n26), 
        .Y(n104) );
  OAI2BB2X1M U148 ( .B0(n219), .B1(n26), .A0N(\Reg_File[7][3] ), .A1N(n26), 
        .Y(n105) );
  OAI2BB2X1M U149 ( .B0(n218), .B1(n26), .A0N(\Reg_File[7][4] ), .A1N(n26), 
        .Y(n106) );
  OAI2BB2X1M U150 ( .B0(n224), .B1(n26), .A0N(\Reg_File[7][5] ), .A1N(n26), 
        .Y(n107) );
  OAI2BB2X1M U151 ( .B0(n217), .B1(n26), .A0N(\Reg_File[7][6] ), .A1N(n26), 
        .Y(n108) );
  OAI2BB2X1M U152 ( .B0(n223), .B1(n26), .A0N(\Reg_File[7][7] ), .A1N(n26), 
        .Y(n109) );
  OAI2BB2X1M U153 ( .B0(n222), .B1(n27), .A0N(\Reg_File[8][0] ), .A1N(n27), 
        .Y(n110) );
  OAI2BB2X1M U154 ( .B0(n221), .B1(n27), .A0N(\Reg_File[8][1] ), .A1N(n27), 
        .Y(n111) );
  OAI2BB2X1M U155 ( .B0(n220), .B1(n27), .A0N(\Reg_File[8][2] ), .A1N(n27), 
        .Y(n112) );
  OAI2BB2X1M U156 ( .B0(n219), .B1(n27), .A0N(\Reg_File[8][3] ), .A1N(n27), 
        .Y(n113) );
  OAI2BB2X1M U157 ( .B0(n218), .B1(n27), .A0N(\Reg_File[8][4] ), .A1N(n27), 
        .Y(n114) );
  OAI2BB2X1M U158 ( .B0(n224), .B1(n27), .A0N(\Reg_File[8][5] ), .A1N(n27), 
        .Y(n115) );
  OAI2BB2X1M U159 ( .B0(n217), .B1(n27), .A0N(\Reg_File[8][6] ), .A1N(n27), 
        .Y(n116) );
  OAI2BB2X1M U160 ( .B0(n223), .B1(n27), .A0N(\Reg_File[8][7] ), .A1N(n27), 
        .Y(n117) );
  OAI2BB2X1M U161 ( .B0(n222), .B1(n29), .A0N(\Reg_File[9][0] ), .A1N(n29), 
        .Y(n118) );
  OAI2BB2X1M U162 ( .B0(n221), .B1(n29), .A0N(\Reg_File[9][1] ), .A1N(n29), 
        .Y(n119) );
  OAI2BB2X1M U163 ( .B0(n220), .B1(n29), .A0N(\Reg_File[9][2] ), .A1N(n29), 
        .Y(n120) );
  OAI2BB2X1M U164 ( .B0(n219), .B1(n29), .A0N(\Reg_File[9][3] ), .A1N(n29), 
        .Y(n121) );
  OAI2BB2X1M U165 ( .B0(n218), .B1(n29), .A0N(\Reg_File[9][4] ), .A1N(n29), 
        .Y(n122) );
  OAI2BB2X1M U166 ( .B0(n224), .B1(n29), .A0N(\Reg_File[9][5] ), .A1N(n29), 
        .Y(n123) );
  OAI2BB2X1M U167 ( .B0(n217), .B1(n29), .A0N(\Reg_File[9][6] ), .A1N(n29), 
        .Y(n124) );
  OAI2BB2X1M U168 ( .B0(n223), .B1(n29), .A0N(\Reg_File[9][7] ), .A1N(n29), 
        .Y(n125) );
  OAI2BB2X1M U169 ( .B0(n222), .B1(n31), .A0N(\Reg_File[10][0] ), .A1N(n31), 
        .Y(n126) );
  OAI2BB2X1M U170 ( .B0(n221), .B1(n31), .A0N(\Reg_File[10][1] ), .A1N(n31), 
        .Y(n127) );
  OAI2BB2X1M U171 ( .B0(n220), .B1(n31), .A0N(\Reg_File[10][2] ), .A1N(n31), 
        .Y(n128) );
  OAI2BB2X1M U172 ( .B0(n219), .B1(n31), .A0N(\Reg_File[10][3] ), .A1N(n31), 
        .Y(n129) );
  OAI2BB2X1M U173 ( .B0(n218), .B1(n31), .A0N(\Reg_File[10][4] ), .A1N(n31), 
        .Y(n130) );
  OAI2BB2X1M U174 ( .B0(n224), .B1(n31), .A0N(\Reg_File[10][5] ), .A1N(n31), 
        .Y(n131) );
  OAI2BB2X1M U175 ( .B0(n217), .B1(n31), .A0N(\Reg_File[10][6] ), .A1N(n31), 
        .Y(n132) );
  OAI2BB2X1M U176 ( .B0(n223), .B1(n31), .A0N(\Reg_File[10][7] ), .A1N(n31), 
        .Y(n133) );
  OAI2BB2X1M U177 ( .B0(n222), .B1(n32), .A0N(\Reg_File[11][0] ), .A1N(n32), 
        .Y(n134) );
  OAI2BB2X1M U178 ( .B0(n221), .B1(n32), .A0N(\Reg_File[11][1] ), .A1N(n32), 
        .Y(n135) );
  OAI2BB2X1M U179 ( .B0(n220), .B1(n32), .A0N(\Reg_File[11][2] ), .A1N(n32), 
        .Y(n136) );
  OAI2BB2X1M U180 ( .B0(n219), .B1(n32), .A0N(\Reg_File[11][3] ), .A1N(n32), 
        .Y(n137) );
  OAI2BB2X1M U181 ( .B0(n218), .B1(n32), .A0N(\Reg_File[11][4] ), .A1N(n32), 
        .Y(n138) );
  OAI2BB2X1M U182 ( .B0(n224), .B1(n32), .A0N(\Reg_File[11][5] ), .A1N(n32), 
        .Y(n139) );
  OAI2BB2X1M U183 ( .B0(n217), .B1(n32), .A0N(\Reg_File[11][6] ), .A1N(n32), 
        .Y(n140) );
  OAI2BB2X1M U184 ( .B0(n223), .B1(n32), .A0N(\Reg_File[11][7] ), .A1N(n32), 
        .Y(n141) );
  OAI2BB2X1M U185 ( .B0(n222), .B1(n33), .A0N(\Reg_File[12][0] ), .A1N(n33), 
        .Y(n142) );
  OAI2BB2X1M U186 ( .B0(n221), .B1(n33), .A0N(\Reg_File[12][1] ), .A1N(n33), 
        .Y(n143) );
  OAI2BB2X1M U187 ( .B0(n220), .B1(n33), .A0N(\Reg_File[12][2] ), .A1N(n33), 
        .Y(n144) );
  OAI2BB2X1M U188 ( .B0(n219), .B1(n33), .A0N(\Reg_File[12][3] ), .A1N(n33), 
        .Y(n145) );
  OAI2BB2X1M U189 ( .B0(n218), .B1(n33), .A0N(\Reg_File[12][4] ), .A1N(n33), 
        .Y(n146) );
  OAI2BB2X1M U190 ( .B0(n224), .B1(n33), .A0N(\Reg_File[12][5] ), .A1N(n33), 
        .Y(n147) );
  OAI2BB2X1M U191 ( .B0(n217), .B1(n33), .A0N(\Reg_File[12][6] ), .A1N(n33), 
        .Y(n148) );
  OAI2BB2X1M U192 ( .B0(n223), .B1(n33), .A0N(\Reg_File[12][7] ), .A1N(n33), 
        .Y(n149) );
  OAI2BB2X1M U193 ( .B0(n222), .B1(n34), .A0N(\Reg_File[13][0] ), .A1N(n34), 
        .Y(n150) );
  OAI2BB2X1M U194 ( .B0(n221), .B1(n34), .A0N(\Reg_File[13][1] ), .A1N(n34), 
        .Y(n151) );
  OAI2BB2X1M U195 ( .B0(n220), .B1(n34), .A0N(\Reg_File[13][2] ), .A1N(n34), 
        .Y(n152) );
  OAI2BB2X1M U196 ( .B0(n219), .B1(n34), .A0N(\Reg_File[13][3] ), .A1N(n34), 
        .Y(n153) );
  OAI2BB2X1M U197 ( .B0(n218), .B1(n34), .A0N(\Reg_File[13][4] ), .A1N(n34), 
        .Y(n154) );
  OAI2BB2X1M U198 ( .B0(n224), .B1(n34), .A0N(\Reg_File[13][5] ), .A1N(n34), 
        .Y(n155) );
  OAI2BB2X1M U199 ( .B0(n217), .B1(n34), .A0N(\Reg_File[13][6] ), .A1N(n34), 
        .Y(n156) );
  OAI2BB2X1M U200 ( .B0(n223), .B1(n34), .A0N(\Reg_File[13][7] ), .A1N(n34), 
        .Y(n157) );
  OAI2BB2X1M U201 ( .B0(n222), .B1(n35), .A0N(\Reg_File[14][0] ), .A1N(n35), 
        .Y(n158) );
  OAI2BB2X1M U202 ( .B0(n221), .B1(n35), .A0N(\Reg_File[14][1] ), .A1N(n35), 
        .Y(n159) );
  OAI2BB2X1M U203 ( .B0(n220), .B1(n35), .A0N(\Reg_File[14][2] ), .A1N(n35), 
        .Y(n160) );
  OAI2BB2X1M U204 ( .B0(n219), .B1(n35), .A0N(\Reg_File[14][3] ), .A1N(n35), 
        .Y(n161) );
  OAI2BB2X1M U205 ( .B0(n218), .B1(n35), .A0N(\Reg_File[14][4] ), .A1N(n35), 
        .Y(n162) );
  OAI2BB2X1M U206 ( .B0(n224), .B1(n35), .A0N(\Reg_File[14][5] ), .A1N(n35), 
        .Y(n163) );
  OAI2BB2X1M U207 ( .B0(n217), .B1(n35), .A0N(\Reg_File[14][6] ), .A1N(n35), 
        .Y(n164) );
  OAI2BB2X1M U208 ( .B0(n223), .B1(n35), .A0N(\Reg_File[14][7] ), .A1N(n35), 
        .Y(n165) );
  OAI2BB2X1M U209 ( .B0(n222), .B1(n37), .A0N(\Reg_File[15][0] ), .A1N(n37), 
        .Y(n166) );
  OAI2BB2X1M U210 ( .B0(n221), .B1(n37), .A0N(\Reg_File[15][1] ), .A1N(n37), 
        .Y(n167) );
  OAI2BB2X1M U211 ( .B0(n220), .B1(n37), .A0N(\Reg_File[15][2] ), .A1N(n37), 
        .Y(n168) );
  OAI2BB2X1M U212 ( .B0(n219), .B1(n37), .A0N(\Reg_File[15][3] ), .A1N(n37), 
        .Y(n169) );
  OAI2BB2X1M U213 ( .B0(n218), .B1(n37), .A0N(\Reg_File[15][4] ), .A1N(n37), 
        .Y(n170) );
  OAI2BB2X1M U214 ( .B0(n224), .B1(n37), .A0N(\Reg_File[15][5] ), .A1N(n37), 
        .Y(n171) );
  OAI2BB2X1M U215 ( .B0(n217), .B1(n37), .A0N(\Reg_File[15][6] ), .A1N(n37), 
        .Y(n172) );
  OAI2BB2X1M U216 ( .B0(n223), .B1(n37), .A0N(\Reg_File[15][7] ), .A1N(n37), 
        .Y(n173) );
  OAI2BB2X1M U217 ( .B0(n222), .B1(n17), .A0N(Reg2[0]), .A1N(n17), .Y(n62) );
  OAI2BB2X1M U218 ( .B0(n221), .B1(n17), .A0N(Reg2[1]), .A1N(n17), .Y(n63) );
  OAI2BB2X1M U219 ( .B0(n220), .B1(n17), .A0N(Reg2[2]), .A1N(n17), .Y(n64) );
  OAI2BB2X1M U220 ( .B0(n219), .B1(n17), .A0N(Reg2[3]), .A1N(n17), .Y(n65) );
  OAI2BB2X1M U221 ( .B0(n218), .B1(n17), .A0N(Reg2[4]), .A1N(n17), .Y(n66) );
  OAI2BB2X1M U222 ( .B0(n224), .B1(n17), .A0N(Reg2[5]), .A1N(n17), .Y(n67) );
  OAI2BB2X1M U223 ( .B0(n217), .B1(n17), .A0N(Reg2[6]), .A1N(n17), .Y(n68) );
  OAI2BB2X1M U224 ( .B0(n222), .B1(n19), .A0N(Reg3[0]), .A1N(n19), .Y(n70) );
  OAI2BB2X1M U225 ( .B0(n221), .B1(n19), .A0N(Reg3[1]), .A1N(n19), .Y(n71) );
  OAI2BB2X1M U226 ( .B0(n220), .B1(n19), .A0N(Reg3[2]), .A1N(n19), .Y(n72) );
  OAI2BB2X1M U227 ( .B0(n219), .B1(n19), .A0N(Reg3[3]), .A1N(n19), .Y(n73) );
  OAI2BB2X1M U228 ( .B0(n218), .B1(n19), .A0N(Reg3[4]), .A1N(n19), .Y(n74) );
  OAI2BB2X1M U229 ( .B0(n217), .B1(n19), .A0N(Reg3[6]), .A1N(n19), .Y(n76) );
  OAI2BB2X1M U230 ( .B0(n223), .B1(n19), .A0N(Reg3[7]), .A1N(n19), .Y(n77) );
  NOR2BX2M U231 ( .AN(n11), .B(N13), .Y(n25) );
  OAI2BB2X1M U232 ( .B0(n223), .B1(n17), .A0N(Reg2[7]), .A1N(n17), .Y(n69) );
  OAI2BB2X1M U233 ( .B0(n224), .B1(n19), .A0N(Reg3[5]), .A1N(n19), .Y(n75) );
  AND2X2M U234 ( .A(N13), .B(n11), .Y(n36) );
  INVX2M U235 ( .A(N11), .Y(n201) );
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
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24;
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
  ADDFX2M \u_div/u_fa_PartRem_1_1_0  ( .A(\u_div/PartRem[2][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[1][1] ), .S(\u_div/SumTmp[1][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_0  ( .A(\u_div/PartRem[3][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[2][1] ), .S(\u_div/SumTmp[2][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_0  ( .A(\u_div/PartRem[4][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[3][1] ), .S(\u_div/SumTmp[3][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_0  ( .A(\u_div/PartRem[5][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[4][1] ), .S(\u_div/SumTmp[4][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_0  ( .A(\u_div/PartRem[6][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[5][1] ), .S(\u_div/SumTmp[5][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_6_0  ( .A(\u_div/PartRem[7][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[6][1] ), .S(\u_div/SumTmp[6][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_5  ( .A(\u_div/PartRem[1][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] )
         );
  ADDHX1M \u_div/u_ha_QInc_1  ( .A(\u_div/QInv [1]), .B(\u_div/QIncCry [1]), 
        .CO(\u_div/QIncCry [2]), .S(quotient[1]) );
  ADDHX1M \u_div/u_ha_QInc_0  ( .A(\u_div/QInv [0]), .B(\u_div/QIncCry [0]), 
        .CO(\u_div/QIncCry [1]), .S(quotient[0]) );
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
  ADDFX2M \u_div/u_fa_PartRem_1_0_0  ( .A(\u_div/PartRem[1][0] ), .B(n10), 
        .CI(n11), .CO(\u_div/CryTmp[0][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_1  ( .A(\u_div/PartRem[1][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_1_2  ( .A(\u_div/PartRem[2][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), 
        .S(\u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_4  ( .A(\u_div/PartRem[3][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), 
        .S(\u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_1_1  ( .A(\u_div/PartRem[2][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), 
        .S(\u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_3  ( .A(\u_div/PartRem[3][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), 
        .S(\u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_2  ( .A(\u_div/PartRem[3][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), 
        .S(\u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_1  ( .A(\u_div/PartRem[3][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), 
        .S(\u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_4  ( .A(\u_div/PartRem[4][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), 
        .S(\u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_3  ( .A(\u_div/PartRem[4][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), 
        .S(\u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_2  ( .A(\u_div/PartRem[4][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), 
        .S(\u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_3_1  ( .A(\u_div/PartRem[4][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), 
        .S(\u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_3  ( .A(\u_div/PartRem[5][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), 
        .S(\u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_2  ( .A(\u_div/PartRem[5][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), 
        .S(\u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_4_1  ( .A(\u_div/PartRem[5][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), 
        .S(\u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_2  ( .A(\u_div/PartRem[6][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), 
        .S(\u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_5_1  ( .A(\u_div/PartRem[6][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), 
        .S(\u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_2_6  ( .A(\u_div/PartRem[3][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[2][6] ), .CO(\u_div/CryTmp[2][7] ), 
        .S(\u_div/SumTmp[2][6] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_0_6  ( .A(\u_div/PartRem[1][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] )
         );
  XOR2X2M \u_div/u_ha_QInc_8  ( .A(\u_div/QInv [8]), .B(\u_div/QIncCry [8]), 
        .Y(quotient[8]) );
  ADDFHX1M \u_div/u_fa_PartRem_1_3_5  ( .A(\u_div/PartRem[4][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[3][5] ), .CO(\u_div/CryTmp[3][6] ), 
        .S(\u_div/SumTmp[3][5] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_4_4  ( .A(\u_div/PartRem[5][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[4][4] ), .CO(\u_div/CryTmp[4][5] ), 
        .S(\u_div/SumTmp[4][4] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_5_3  ( .A(\u_div/PartRem[6][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[5][3] ), .CO(\u_div/CryTmp[5][4] ), 
        .S(\u_div/SumTmp[5][3] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_1_6  ( .A(\u_div/PartRem[2][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), 
        .S(\u_div/SumTmp[1][6] ) );
  ADDFHX1M \u_div/u_fa_PartRem_1_2_5  ( .A(\u_div/PartRem[3][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), 
        .S(\u_div/SumTmp[2][5] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_7_1  ( .A(n1), .B(\u_div/BInv [1]), .CI(
        \u_div/CryTmp[7][1] ), .CO(\u_div/CryTmp[7][2] ), .S(
        \u_div/SumTmp[7][1] ) );
  ADDFXLM \u_div/u_fa_PartRem_1_6_2  ( .A(\u_div/PartRem[7][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[6][2] ), .CO(\u_div/CryTmp[6][3] ), 
        .S(\u_div/SumTmp[6][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_1_0_2  ( .A(\u_div/PartRem[1][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] )
         );
  ADDFX2M \u_div/u_fa_PartRem_1_6_1  ( .A(\u_div/PartRem[7][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), 
        .S(\u_div/SumTmp[6][1] ) );
  INVX6M U1 ( .A(b[7]), .Y(n11) );
  AND2X2M U2 ( .A(n12), .B(\u_div/SumTmp[8][0] ), .Y(n1) );
  XOR2X2M U3 ( .A(n11), .B(b[5]), .Y(\u_div/BInv [5]) );
  XOR2X2M U4 ( .A(a[8]), .B(a[0]), .Y(\u_div/AInv [0]) );
  AND2X2M U5 ( .A(\u_div/CryTmp[4][5] ), .B(n24), .Y(n17) );
  MX2XLM U6 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(n18), 
        .Y(\u_div/PartRem[3][2] ) );
  MX2XLM U7 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(n17), 
        .Y(\u_div/PartRem[4][2] ) );
  MX2XLM U8 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][2] ) );
  MX2XLM U9 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(n16), 
        .Y(\u_div/PartRem[5][2] ) );
  AND2X2M U10 ( .A(\u_div/CryTmp[3][6] ), .B(\u_div/BInv [6]), .Y(n18) );
  AND2X2M U11 ( .A(n22), .B(\u_div/BInv [2]), .Y(n21) );
  CLKXOR2X2M U12 ( .A(n11), .B(b[2]), .Y(\u_div/BInv [2]) );
  CLKXOR2X2M U13 ( .A(n11), .B(b[3]), .Y(\u_div/BInv [3]) );
  XOR2X2M U14 ( .A(n11), .B(b[4]), .Y(\u_div/BInv [4]) );
  XOR2X2M U15 ( .A(n11), .B(b[6]), .Y(\u_div/BInv [6]) );
  XOR2XLM U16 ( .A(n11), .B(n10), .Y(n2) );
  CLKXOR2X2M U17 ( .A(n2), .B(\u_div/AIncCry [7]), .Y(\u_div/SumTmp[7][0] ) );
  NAND2X1M U18 ( .A(\u_div/AIncCry [7]), .B(n10), .Y(n3) );
  NAND2XLM U19 ( .A(\u_div/AIncCry [7]), .B(n11), .Y(n4) );
  NAND2XLM U20 ( .A(n10), .B(n11), .Y(n5) );
  NAND3X2M U21 ( .A(n5), .B(n4), .C(n3), .Y(\u_div/CryTmp[7][1] ) );
  BUFX2M U22 ( .A(\u_div/BInv [0]), .Y(n10) );
  MXI2XLM U23 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        \u_div/QAbs [1]), .Y(n6) );
  MX2XLM U24 ( .A(n1), .B(\u_div/SumTmp[7][1] ), .S0(n14), .Y(
        \u_div/PartRem[7][2] ) );
  MX2XLM U25 ( .A(\u_div/PartRem[7][2] ), .B(\u_div/SumTmp[6][2] ), .S0(n15), 
        .Y(\u_div/PartRem[6][3] ) );
  MX2XLM U26 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(n16), 
        .Y(\u_div/PartRem[5][3] ) );
  MX2XLM U27 ( .A(\u_div/PartRem[6][3] ), .B(\u_div/SumTmp[5][3] ), .S0(n16), 
        .Y(\u_div/PartRem[5][4] ) );
  MX2XLM U28 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(n17), 
        .Y(\u_div/PartRem[4][4] ) );
  MX2XLM U29 ( .A(\u_div/PartRem[5][4] ), .B(\u_div/SumTmp[4][4] ), .S0(n17), 
        .Y(\u_div/PartRem[4][5] ) );
  MX2XLM U30 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(n18), 
        .Y(\u_div/PartRem[3][5] ) );
  MX2XLM U31 ( .A(\u_div/PartRem[4][5] ), .B(\u_div/SumTmp[3][5] ), .S0(n18), 
        .Y(\u_div/PartRem[3][6] ) );
  MX2XLM U32 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][5] ) );
  MX2XLM U33 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][6] ) );
  MX2XLM U34 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][5] ) );
  CLKAND2X2M U35 ( .A(n11), .B(n10), .Y(n7) );
  MX2X2M U36 ( .A(\u_div/PartRem[7][0] ), .B(\u_div/SumTmp[6][0] ), .S0(n15), 
        .Y(\u_div/PartRem[6][1] ) );
  MX2X2M U37 ( .A(\u_div/PartRem[6][0] ), .B(\u_div/SumTmp[5][0] ), .S0(n16), 
        .Y(\u_div/PartRem[5][1] ) );
  MX2X2M U38 ( .A(\u_div/PartRem[5][0] ), .B(\u_div/SumTmp[4][0] ), .S0(n17), 
        .Y(\u_div/PartRem[4][1] ) );
  MX2X2M U39 ( .A(\u_div/PartRem[4][0] ), .B(\u_div/SumTmp[3][0] ), .S0(n18), 
        .Y(\u_div/PartRem[3][1] ) );
  MX2X2M U40 ( .A(\u_div/PartRem[3][0] ), .B(\u_div/SumTmp[2][0] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][1] ) );
  AND2X2M U41 ( .A(n21), .B(\u_div/BInv [1]), .Y(n20) );
  MX2X2M U42 ( .A(\u_div/PartRem[2][0] ), .B(\u_div/SumTmp[1][0] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][1] ) );
  AND2X2M U43 ( .A(n24), .B(\u_div/BInv [4]), .Y(n23) );
  XNOR2XLM U44 ( .A(n10), .B(b[7]), .Y(\u_div/SumTmp[8][0] ) );
  CLKINVX2M U45 ( .A(\u_div/CryTmp[0][7] ), .Y(n9) );
  XNOR2XLM U46 ( .A(n11), .B(b[1]), .Y(n8) );
  XOR2XLM U47 ( .A(b[0]), .B(n11), .Y(\u_div/BInv [0]) );
  XOR2XLM U48 ( .A(a[8]), .B(b[7]), .Y(n13) );
  OR2X2M U49 ( .A(\u_div/PartRem[2][7] ), .B(\u_div/CryTmp[1][7] ), .Y(
        \u_div/QAbs [1]) );
  NAND2X2M U50 ( .A(n6), .B(n9), .Y(\u_div/QAbs [0]) );
  INVX2M U51 ( .A(n8), .Y(\u_div/BInv [1]) );
  CLKXOR2X2M U52 ( .A(n12), .B(n13), .Y(\u_div/QInv [8]) );
  CLKXOR2X2M U53 ( .A(n14), .B(n13), .Y(\u_div/QInv [7]) );
  CLKXOR2X2M U54 ( .A(n15), .B(n13), .Y(\u_div/QInv [6]) );
  CLKXOR2X2M U55 ( .A(n16), .B(n13), .Y(\u_div/QInv [5]) );
  CLKXOR2X2M U56 ( .A(n17), .B(n13), .Y(\u_div/QInv [4]) );
  CLKXOR2X2M U57 ( .A(n18), .B(n13), .Y(\u_div/QInv [3]) );
  CLKXOR2X2M U58 ( .A(\u_div/CryTmp[2][7] ), .B(n13), .Y(\u_div/QInv [2]) );
  CLKXOR2X2M U59 ( .A(\u_div/QAbs [1]), .B(n13), .Y(\u_div/QInv [1]) );
  CLKXOR2X2M U60 ( .A(\u_div/QAbs [0]), .B(n13), .Y(\u_div/QInv [0]) );
  AND2X1M U61 ( .A(n19), .B(n13), .Y(\u_div/QIncCry [0]) );
  CLKMX2X2M U62 ( .A(\u_div/PartRem[3][6] ), .B(\u_div/SumTmp[2][6] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][7] ) );
  AND3X1M U63 ( .A(n20), .B(n19), .C(n7), .Y(n12) );
  NAND3BX1M U64 ( .AN(b[0]), .B(n11), .C(n20), .Y(n19) );
  CLKMX2X2M U65 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(n15), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U66 ( .A(\u_div/AIncCry [7]), .B(\u_div/SumTmp[7][0] ), .S0(n14), 
        .Y(\u_div/PartRem[7][1] ) );
  AND2X1M U67 ( .A(\u_div/CryTmp[7][2] ), .B(n21), .Y(n14) );
  CLKMX2X2M U68 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U69 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(n18), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U70 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(n17), .Y(\u_div/PartRem[4][3] ) );
  AND2X1M U71 ( .A(\u_div/CryTmp[6][3] ), .B(n22), .Y(n15) );
  AND2X1M U72 ( .A(n23), .B(\u_div/BInv [3]), .Y(n22) );
  CLKMX2X2M U73 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U74 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(n18), .Y(\u_div/PartRem[3][3] ) );
  AND2X1M U75 ( .A(\u_div/CryTmp[5][4] ), .B(n23), .Y(n16) );
  CLKMX2X2M U76 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U77 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        \u_div/CryTmp[2][7] ), .Y(\u_div/PartRem[2][3] ) );
  AND2X1M U78 ( .A(\u_div/BInv [6]), .B(\u_div/BInv [5]), .Y(n24) );
  CLKMX2X2M U79 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U80 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        \u_div/QAbs [1]), .Y(\u_div/PartRem[1][2] ) );
  CLKXOR2X2M U81 ( .A(a[8]), .B(a[6]), .Y(\u_div/AInv [6]) );
  CLKXOR2X2M U82 ( .A(a[8]), .B(a[5]), .Y(\u_div/AInv [5]) );
  CLKXOR2X2M U83 ( .A(a[8]), .B(a[4]), .Y(\u_div/AInv [4]) );
  CLKXOR2X2M U84 ( .A(a[8]), .B(a[3]), .Y(\u_div/AInv [3]) );
  CLKXOR2X2M U85 ( .A(a[8]), .B(a[2]), .Y(\u_div/AInv [2]) );
  CLKXOR2X2M U86 ( .A(a[8]), .B(a[1]), .Y(\u_div/AInv [1]) );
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
  INVXLM U1 ( .A(B[6]), .Y(n3) );
  INVXLM U2 ( .A(B[1]), .Y(n8) );
  INVXLM U3 ( .A(A[0]), .Y(n1) );
  INVXLM U4 ( .A(B[2]), .Y(n7) );
  INVXLM U5 ( .A(B[3]), .Y(n6) );
  INVXLM U6 ( .A(B[4]), .Y(n5) );
  INVXLM U7 ( .A(B[5]), .Y(n4) );
  INVXLM U8 ( .A(B[8]), .Y(n2) );
  XNOR2XLM U9 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U10 ( .A(B[0]), .Y(n9) );
  NAND2X2M U11 ( .A(B[0]), .B(n1), .Y(carry[1]) );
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
  INVXLM U2 ( .A(A[0]), .Y(n2) );
  XNOR2X2M U3 ( .A(B[0]), .B(n2), .Y(SUM[0]) );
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

  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16_DW01_add_1 FS_1 ( .A({
        \A1[13] , \A1[12] , \A1[11] , \A1[10] , \A1[9] , \A1[8] , \A1[7] , 
        \A1[6] , \A1[5] , \A1[4] , \A1[3] , \A1[2] , \A1[1] , \A1[0] }), .B({
        n10, n16, n15, n14, n13, n11, n12, \A2[6] , 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0}), .CI(1'b0), .SUM(PRODUCT[15:2]) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S14_7_0 ( .A(ZA), .B(ZB), .CI(\SUMB[7][0] ), .CO(\A2[6] ), .S(
        \A1[5] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n7), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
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
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n6), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n5), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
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
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n4), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n3), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n9), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n8), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  AND2X2M U2 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\SUMB[7][7] ), .Y(n10) );
  INVXLM U10 ( .A(B[1]), .Y(n31) );
  INVXLM U11 ( .A(B[4]), .Y(n28) );
  INVXLM U12 ( .A(B[2]), .Y(n30) );
  INVXLM U13 ( .A(B[3]), .Y(n29) );
  INVXLM U14 ( .A(A[0]), .Y(n40) );
  INVXLM U15 ( .A(A[1]), .Y(n39) );
  INVXLM U16 ( .A(A[2]), .Y(n38) );
  NOR2XLM U17 ( .A(A[0]), .B(n25), .Y(\ab[0][7] ) );
  INVXLM U18 ( .A(ZB), .Y(n25) );
  INVXLM U19 ( .A(B[6]), .Y(n26) );
  INVXLM U20 ( .A(B[5]), .Y(n27) );
  INVXLM U21 ( .A(A[3]), .Y(n37) );
  INVXLM U22 ( .A(A[4]), .Y(n36) );
  NOR2XLM U23 ( .A(B[6]), .B(n33), .Y(\ab[7][6] ) );
  INVXLM U24 ( .A(A[5]), .Y(n35) );
  INVXLM U25 ( .A(ZA), .Y(n33) );
  INVX2M U26 ( .A(\ab[0][5] ), .Y(n22) );
  INVX2M U27 ( .A(\ab[0][4] ), .Y(n21) );
  INVX2M U28 ( .A(\ab[0][2] ), .Y(n19) );
  INVX2M U29 ( .A(\ab[0][3] ), .Y(n20) );
  INVX2M U30 ( .A(\ab[0][6] ), .Y(n23) );
  XNOR2X2M U31 ( .A(\ab[1][0] ), .B(n18), .Y(PRODUCT[1]) );
  INVX2M U32 ( .A(\ab[0][1] ), .Y(n18) );
  CLKXOR2X2M U33 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  INVX2M U34 ( .A(\ab[0][7] ), .Y(n24) );
  XNOR2X2M U35 ( .A(\ab[1][6] ), .B(n24), .Y(\SUMB[1][6] ) );
  XNOR2X2M U36 ( .A(\ab[1][5] ), .B(n23), .Y(\SUMB[1][5] ) );
  XNOR2X2M U37 ( .A(\ab[1][4] ), .B(n22), .Y(\SUMB[1][4] ) );
  XNOR2X2M U38 ( .A(\ab[1][3] ), .B(n21), .Y(\SUMB[1][3] ) );
  XNOR2X2M U39 ( .A(\ab[1][1] ), .B(n19), .Y(\SUMB[1][1] ) );
  XNOR2X2M U40 ( .A(\ab[1][2] ), .B(n20), .Y(\SUMB[1][2] ) );
  AND2X2M U41 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  XNOR2X2M U42 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U43 ( .A(\SUMB[7][1] ), .Y(n17) );
  CLKXOR2X2M U44 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  AND2X2M U45 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U46 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U47 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  AND2X2M U48 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n13) );
  AND2X2M U49 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U50 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  CLKXOR2X2M U51 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  CLKXOR2X2M U52 ( .A(\CARRYB[7][6] ), .B(\SUMB[7][7] ), .Y(\A1[12] ) );
  AND2X2M U53 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  INVX2M U54 ( .A(B[0]), .Y(n32) );
  INVX2M U55 ( .A(A[6]), .Y(n34) );
  NOR2X1M U56 ( .A(n25), .B(n33), .Y(\ab[7][7] ) );
  NOR2X1M U57 ( .A(B[5]), .B(n33), .Y(\ab[7][5] ) );
  NOR2X1M U58 ( .A(B[4]), .B(n33), .Y(\ab[7][4] ) );
  NOR2X1M U59 ( .A(B[3]), .B(n33), .Y(\ab[7][3] ) );
  NOR2X1M U60 ( .A(B[2]), .B(n33), .Y(\ab[7][2] ) );
  NOR2X1M U61 ( .A(B[1]), .B(n33), .Y(\ab[7][1] ) );
  NOR2X1M U62 ( .A(B[0]), .B(n33), .Y(\ab[7][0] ) );
  NOR2X1M U63 ( .A(A[6]), .B(n25), .Y(\ab[6][7] ) );
  NOR2X1M U64 ( .A(n34), .B(n26), .Y(\ab[6][6] ) );
  NOR2X1M U65 ( .A(n34), .B(n27), .Y(\ab[6][5] ) );
  NOR2X1M U66 ( .A(n34), .B(n28), .Y(\ab[6][4] ) );
  NOR2X1M U67 ( .A(n34), .B(n29), .Y(\ab[6][3] ) );
  NOR2X1M U68 ( .A(n34), .B(n30), .Y(\ab[6][2] ) );
  NOR2X1M U69 ( .A(n34), .B(n31), .Y(\ab[6][1] ) );
  NOR2X1M U70 ( .A(n34), .B(n32), .Y(\ab[6][0] ) );
  NOR2X1M U71 ( .A(A[5]), .B(n25), .Y(\ab[5][7] ) );
  NOR2X1M U72 ( .A(n26), .B(n35), .Y(\ab[5][6] ) );
  NOR2X1M U73 ( .A(n27), .B(n35), .Y(\ab[5][5] ) );
  NOR2X1M U74 ( .A(n28), .B(n35), .Y(\ab[5][4] ) );
  NOR2X1M U75 ( .A(n29), .B(n35), .Y(\ab[5][3] ) );
  NOR2X1M U76 ( .A(n30), .B(n35), .Y(\ab[5][2] ) );
  NOR2X1M U77 ( .A(n31), .B(n35), .Y(\ab[5][1] ) );
  NOR2X1M U78 ( .A(n32), .B(n35), .Y(\ab[5][0] ) );
  NOR2X1M U79 ( .A(A[4]), .B(n25), .Y(\ab[4][7] ) );
  NOR2X1M U80 ( .A(n26), .B(n36), .Y(\ab[4][6] ) );
  NOR2X1M U81 ( .A(n27), .B(n36), .Y(\ab[4][5] ) );
  NOR2X1M U82 ( .A(n28), .B(n36), .Y(\ab[4][4] ) );
  NOR2X1M U83 ( .A(n29), .B(n36), .Y(\ab[4][3] ) );
  NOR2X1M U84 ( .A(n30), .B(n36), .Y(\ab[4][2] ) );
  NOR2X1M U85 ( .A(n31), .B(n36), .Y(\ab[4][1] ) );
  NOR2X1M U86 ( .A(n32), .B(n36), .Y(\ab[4][0] ) );
  NOR2X1M U87 ( .A(A[3]), .B(n25), .Y(\ab[3][7] ) );
  NOR2X1M U88 ( .A(n26), .B(n37), .Y(\ab[3][6] ) );
  NOR2X1M U89 ( .A(n27), .B(n37), .Y(\ab[3][5] ) );
  NOR2X1M U90 ( .A(n28), .B(n37), .Y(\ab[3][4] ) );
  NOR2X1M U91 ( .A(n29), .B(n37), .Y(\ab[3][3] ) );
  NOR2X1M U92 ( .A(n30), .B(n37), .Y(\ab[3][2] ) );
  NOR2X1M U93 ( .A(n31), .B(n37), .Y(\ab[3][1] ) );
  NOR2X1M U94 ( .A(n32), .B(n37), .Y(\ab[3][0] ) );
  NOR2X1M U95 ( .A(A[2]), .B(n25), .Y(\ab[2][7] ) );
  NOR2X1M U96 ( .A(n26), .B(n38), .Y(\ab[2][6] ) );
  NOR2X1M U97 ( .A(n27), .B(n38), .Y(\ab[2][5] ) );
  NOR2X1M U98 ( .A(n28), .B(n38), .Y(\ab[2][4] ) );
  NOR2X1M U99 ( .A(n29), .B(n38), .Y(\ab[2][3] ) );
  NOR2X1M U100 ( .A(n30), .B(n38), .Y(\ab[2][2] ) );
  NOR2X1M U101 ( .A(n31), .B(n38), .Y(\ab[2][1] ) );
  NOR2X1M U102 ( .A(n32), .B(n38), .Y(\ab[2][0] ) );
  NOR2X1M U103 ( .A(A[1]), .B(n25), .Y(\ab[1][7] ) );
  NOR2X1M U104 ( .A(n26), .B(n39), .Y(\ab[1][6] ) );
  NOR2X1M U105 ( .A(n27), .B(n39), .Y(\ab[1][5] ) );
  NOR2X1M U106 ( .A(n28), .B(n39), .Y(\ab[1][4] ) );
  NOR2X1M U107 ( .A(n29), .B(n39), .Y(\ab[1][3] ) );
  NOR2X1M U108 ( .A(n30), .B(n39), .Y(\ab[1][2] ) );
  NOR2X1M U109 ( .A(n31), .B(n39), .Y(\ab[1][1] ) );
  NOR2X1M U110 ( .A(n32), .B(n39), .Y(\ab[1][0] ) );
  NOR2X1M U111 ( .A(n26), .B(n40), .Y(\ab[0][6] ) );
  NOR2X1M U112 ( .A(n27), .B(n40), .Y(\ab[0][5] ) );
  NOR2X1M U113 ( .A(n28), .B(n40), .Y(\ab[0][4] ) );
  NOR2X1M U114 ( .A(n29), .B(n40), .Y(\ab[0][3] ) );
  NOR2X1M U115 ( .A(n30), .B(n40), .Y(\ab[0][2] ) );
  NOR2X1M U116 ( .A(n31), .B(n40), .Y(\ab[0][1] ) );
  NOR2X1M U117 ( .A(n32), .B(n40), .Y(PRODUCT[0]) );
  CLKINVX1M U119 ( .A(\CARRYB[7][7] ), .Y(\A1[13] ) );
endmodule


module ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16 ( A, B, ALU_FUN, 
        Arith_Enable, CLK, RST, Arith_OUT );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [15:0] Arith_OUT;
  input Arith_Enable, CLK, RST;
  wire   N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31,
         N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59,
         N60, N77, N78, N79, N80, N81, N82, N83, N84, N85, N86, N87, N88, N89,
         N90, N91, N92, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n3, n4, n5;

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
  DFFRQX2M \Arith_OUT_reg[15]  ( .D(N92), .CK(CLK), .RN(RST), .Q(Arith_OUT[15]) );
  DFFRQX2M \Arith_OUT_reg[14]  ( .D(N91), .CK(CLK), .RN(RST), .Q(Arith_OUT[14]) );
  DFFRQX2M \Arith_OUT_reg[13]  ( .D(N90), .CK(CLK), .RN(RST), .Q(Arith_OUT[13]) );
  DFFRQX2M \Arith_OUT_reg[12]  ( .D(N89), .CK(CLK), .RN(RST), .Q(Arith_OUT[12]) );
  DFFRQX2M \Arith_OUT_reg[11]  ( .D(N88), .CK(CLK), .RN(RST), .Q(Arith_OUT[11]) );
  DFFRQX2M \Arith_OUT_reg[10]  ( .D(N87), .CK(CLK), .RN(RST), .Q(Arith_OUT[10]) );
  DFFRQX2M \Arith_OUT_reg[9]  ( .D(N86), .CK(CLK), .RN(RST), .Q(Arith_OUT[9])
         );
  DFFRQX2M \Arith_OUT_reg[8]  ( .D(N85), .CK(CLK), .RN(RST), .Q(Arith_OUT[8])
         );
  DFFRQX2M \Arith_OUT_reg[5]  ( .D(N82), .CK(CLK), .RN(RST), .Q(Arith_OUT[5])
         );
  DFFRQX2M \Arith_OUT_reg[4]  ( .D(N81), .CK(CLK), .RN(RST), .Q(Arith_OUT[4])
         );
  DFFRQX2M \Arith_OUT_reg[3]  ( .D(N80), .CK(CLK), .RN(RST), .Q(Arith_OUT[3])
         );
  DFFRQX2M \Arith_OUT_reg[2]  ( .D(N79), .CK(CLK), .RN(RST), .Q(Arith_OUT[2])
         );
  DFFRQX2M \Arith_OUT_reg[1]  ( .D(N78), .CK(CLK), .RN(RST), .Q(Arith_OUT[1])
         );
  DFFRQX2M \Arith_OUT_reg[0]  ( .D(N77), .CK(CLK), .RN(RST), .Q(Arith_OUT[0])
         );
  DFFRQX1M \Arith_OUT_reg[7]  ( .D(N84), .CK(CLK), .RN(RST), .Q(Arith_OUT[7])
         );
  DFFRQX1M \Arith_OUT_reg[6]  ( .D(N83), .CK(CLK), .RN(RST), .Q(Arith_OUT[6])
         );
  OAI2BB1XLM U3 ( .A0N(N50), .A1N(n3), .B0(n9), .Y(N91) );
  OAI2BB1XLM U4 ( .A0N(N51), .A1N(n3), .B0(n9), .Y(N92) );
  OAI2BB1XLM U7 ( .A0N(N44), .A1N(n3), .B0(n9), .Y(N85) );
  OAI2BB1XLM U8 ( .A0N(N45), .A1N(n3), .B0(n9), .Y(N86) );
  OAI2BB1XLM U9 ( .A0N(N46), .A1N(n3), .B0(n9), .Y(N87) );
  OAI2BB1XLM U10 ( .A0N(N47), .A1N(n3), .B0(n9), .Y(N88) );
  OAI2BB1XLM U11 ( .A0N(N48), .A1N(n3), .B0(n9), .Y(N89) );
  OAI2BB1XLM U12 ( .A0N(N49), .A1N(n3), .B0(n9), .Y(N90) );
  OAI2BB2X1M U13 ( .B0(n17), .B1(n4), .A0N(N40), .A1N(n3), .Y(N81) );
  AOI222X1M U14 ( .A0(N22), .A1(n11), .B0(N56), .B1(n12), .C0(N31), .C1(n13), 
        .Y(n17) );
  OAI2BB2X1M U15 ( .B0(n16), .B1(n4), .A0N(N41), .A1N(n3), .Y(N82) );
  AOI222X1M U16 ( .A0(N23), .A1(n11), .B0(N57), .B1(n12), .C0(N32), .C1(n13), 
        .Y(n16) );
  OAI2BB2X1M U17 ( .B0(n15), .B1(n4), .A0N(N42), .A1N(n3), .Y(N83) );
  AOI222X1M U18 ( .A0(N24), .A1(n11), .B0(N58), .B1(n12), .C0(N33), .C1(n13), 
        .Y(n15) );
  OAI2BB2X1M U19 ( .B0(n14), .B1(n4), .A0N(N43), .A1N(n3), .Y(N84) );
  AOI222X1M U20 ( .A0(N25), .A1(n11), .B0(N59), .B1(n12), .C0(N34), .C1(n13), 
        .Y(n14) );
  OAI2BB2X1M U21 ( .B0(n20), .B1(n4), .A0N(N37), .A1N(n3), .Y(N78) );
  AOI222X1M U22 ( .A0(N19), .A1(n11), .B0(N53), .B1(n12), .C0(N28), .C1(n13), 
        .Y(n20) );
  OAI2BB2X1M U23 ( .B0(n19), .B1(n4), .A0N(N38), .A1N(n3), .Y(N79) );
  AOI222X1M U24 ( .A0(N20), .A1(n11), .B0(N54), .B1(n12), .C0(N29), .C1(n13), 
        .Y(n19) );
  OAI2BB2X1M U25 ( .B0(n18), .B1(n4), .A0N(N39), .A1N(n3), .Y(N80) );
  AOI222X1M U26 ( .A0(N21), .A1(n11), .B0(N55), .B1(n12), .C0(N30), .C1(n13), 
        .Y(n18) );
  INVX2M U27 ( .A(Arith_Enable), .Y(n4) );
  NAND2BX2M U28 ( .AN(n10), .B(Arith_Enable), .Y(n9) );
  AOI222X1M U29 ( .A0(N26), .A1(n11), .B0(N60), .B1(n12), .C0(N35), .C1(n13), 
        .Y(n10) );
  OAI2BB2X1M U30 ( .B0(n21), .B1(n4), .A0N(N36), .A1N(n3), .Y(N77) );
  AOI222X1M U31 ( .A0(N18), .A1(n11), .B0(N52), .B1(n12), .C0(N27), .C1(n13), 
        .Y(n21) );
  INVX2M U32 ( .A(ALU_FUN[1]), .Y(n5) );
  AND2X2M U33 ( .A(ALU_FUN[0]), .B(n5), .Y(n13) );
  NOR2X2M U34 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n11) );
  AND2X2M U35 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n12) );
  BUFX2M U36 ( .A(n8), .Y(n3) );
  NOR3X2M U37 ( .A(n5), .B(ALU_FUN[0]), .C(n4), .Y(n8) );
endmodule


module LOGIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8 ( A, B, ALU_FUN, Logic_Enable, 
        CLK, RST, Logic_OUT );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Logic_OUT;
  input Logic_Enable, CLK, RST;
  wire   N56, N57, N58, N59, N60, N61, N62, N63, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n44;

  DFFRQX2M \Logic_OUT_reg[7]  ( .D(N63), .CK(CLK), .RN(RST), .Q(Logic_OUT[7])
         );
  DFFRQX2M \Logic_OUT_reg[6]  ( .D(N62), .CK(CLK), .RN(RST), .Q(Logic_OUT[6])
         );
  DFFRQX2M \Logic_OUT_reg[5]  ( .D(N61), .CK(CLK), .RN(RST), .Q(Logic_OUT[5])
         );
  DFFRQX2M \Logic_OUT_reg[4]  ( .D(N60), .CK(CLK), .RN(RST), .Q(Logic_OUT[4])
         );
  DFFRQX2M \Logic_OUT_reg[3]  ( .D(N59), .CK(CLK), .RN(RST), .Q(Logic_OUT[3])
         );
  DFFRQX2M \Logic_OUT_reg[2]  ( .D(N58), .CK(CLK), .RN(RST), .Q(Logic_OUT[2])
         );
  DFFRQX2M \Logic_OUT_reg[1]  ( .D(N57), .CK(CLK), .RN(RST), .Q(Logic_OUT[1])
         );
  DFFRQX2M \Logic_OUT_reg[0]  ( .D(N56), .CK(CLK), .RN(RST), .Q(Logic_OUT[0])
         );
  OAI221XLM U3 ( .A0(A[0]), .A1(n1), .B0(n20), .B1(n44), .C0(n41), .Y(N56) );
  OAI21XLM U4 ( .A0(A[0]), .A1(n25), .B0(n1), .Y(n42) );
  OAI221XLM U5 ( .A0(A[1]), .A1(n1), .B0(n20), .B1(n15), .C0(n38), .Y(N57) );
  AOI22XLM U6 ( .A0(n39), .A1(n8), .B0(B[1]), .B1(n40), .Y(n38) );
  INVXLM U7 ( .A(B[1]), .Y(n8) );
  OAI21XLM U8 ( .A0(A[1]), .A1(n25), .B0(n1), .Y(n39) );
  OAI221XLM U9 ( .A0(A[2]), .A1(n1), .B0(n20), .B1(n14), .C0(n35), .Y(N58) );
  AOI22XLM U10 ( .A0(n36), .A1(n7), .B0(B[2]), .B1(n37), .Y(n35) );
  INVXLM U11 ( .A(B[2]), .Y(n7) );
  OAI21XLM U12 ( .A0(A[2]), .A1(n25), .B0(n1), .Y(n36) );
  OAI221XLM U13 ( .A0(A[3]), .A1(n1), .B0(n20), .B1(n13), .C0(n32), .Y(N59) );
  AOI22XLM U14 ( .A0(n33), .A1(n6), .B0(B[3]), .B1(n34), .Y(n32) );
  INVXLM U15 ( .A(B[3]), .Y(n6) );
  OAI21XLM U16 ( .A0(A[3]), .A1(n25), .B0(n1), .Y(n33) );
  OAI221XLM U17 ( .A0(A[4]), .A1(n1), .B0(n20), .B1(n12), .C0(n29), .Y(N60) );
  AOI22XLM U18 ( .A0(n30), .A1(n5), .B0(B[4]), .B1(n31), .Y(n29) );
  INVXLM U19 ( .A(B[4]), .Y(n5) );
  OAI21XLM U20 ( .A0(A[4]), .A1(n25), .B0(n1), .Y(n30) );
  OAI221XLM U21 ( .A0(A[5]), .A1(n1), .B0(n20), .B1(n11), .C0(n26), .Y(N61) );
  AOI22XLM U22 ( .A0(n27), .A1(n4), .B0(B[5]), .B1(n28), .Y(n26) );
  INVXLM U23 ( .A(B[5]), .Y(n4) );
  OAI21XLM U24 ( .A0(A[5]), .A1(n25), .B0(n1), .Y(n27) );
  AOI22XLM U25 ( .A0(n22), .A1(n3), .B0(B[6]), .B1(n23), .Y(n21) );
  INVXLM U26 ( .A(B[6]), .Y(n3) );
  INVXLM U27 ( .A(A[0]), .Y(n44) );
  INVXLM U28 ( .A(A[1]), .Y(n15) );
  INVXLM U29 ( .A(A[2]), .Y(n14) );
  INVXLM U30 ( .A(A[3]), .Y(n13) );
  INVXLM U31 ( .A(A[4]), .Y(n12) );
  INVXLM U32 ( .A(A[5]), .Y(n11) );
  OAI2BB1XLM U33 ( .A0N(ALU_FUN[0]), .A1N(A[7]), .B0(n18), .Y(n17) );
  OAI21XLM U34 ( .A0(ALU_FUN[0]), .A1(A[7]), .B0(B[7]), .Y(n18) );
  NAND2X2M U35 ( .A(Logic_Enable), .B(n2), .Y(n24) );
  OAI21X2M U36 ( .A0(n24), .A1(n44), .B0(n20), .Y(n43) );
  OAI21X2M U37 ( .A0(n24), .A1(n15), .B0(n20), .Y(n40) );
  OAI21X2M U38 ( .A0(n24), .A1(n14), .B0(n20), .Y(n37) );
  OAI21X2M U39 ( .A0(n24), .A1(n13), .B0(n20), .Y(n34) );
  OAI21X2M U40 ( .A0(n24), .A1(n12), .B0(n20), .Y(n31) );
  OAI21X2M U41 ( .A0(n24), .A1(n11), .B0(n20), .Y(n28) );
  OAI21X2M U42 ( .A0(n24), .A1(n10), .B0(n20), .Y(n23) );
  NAND3X2M U43 ( .A(ALU_FUN[0]), .B(n2), .C(Logic_Enable), .Y(n20) );
  OAI221X1M U44 ( .A0(A[6]), .A1(n1), .B0(n10), .B1(n20), .C0(n21), .Y(N62) );
  OAI21X2M U45 ( .A0(A[6]), .A1(n25), .B0(n1), .Y(n22) );
  AOI22X1M U46 ( .A0(n42), .A1(n9), .B0(B[0]), .B1(n43), .Y(n41) );
  INVX2M U47 ( .A(B[0]), .Y(n9) );
  NAND2X2M U48 ( .A(Logic_Enable), .B(ALU_FUN[1]), .Y(n25) );
  INVX2M U49 ( .A(ALU_FUN[1]), .Y(n2) );
  INVX2M U50 ( .A(A[6]), .Y(n10) );
  BUFX2M U51 ( .A(n19), .Y(n1) );
  NAND3BX2M U52 ( .AN(ALU_FUN[0]), .B(ALU_FUN[1]), .C(Logic_Enable), .Y(n19)
         );
  NOR2BX2M U53 ( .AN(Logic_Enable), .B(n16), .Y(N63) );
  XNOR2X2M U54 ( .A(ALU_FUN[1]), .B(n17), .Y(n16) );
endmodule


module SHIFT_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8 ( A, B, ALU_FUN, Shift_Enable, 
        CLK, RST, Shift_OUT );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Shift_OUT;
  input Shift_Enable, CLK, RST;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n1, n2, n3;

  DFFRQX2M \Shift_OUT_reg[7]  ( .D(N31), .CK(CLK), .RN(RST), .Q(Shift_OUT[7])
         );
  DFFRQX2M \Shift_OUT_reg[6]  ( .D(N30), .CK(CLK), .RN(RST), .Q(Shift_OUT[6])
         );
  DFFRQX2M \Shift_OUT_reg[5]  ( .D(N29), .CK(CLK), .RN(RST), .Q(Shift_OUT[5])
         );
  DFFRQX2M \Shift_OUT_reg[4]  ( .D(N28), .CK(CLK), .RN(RST), .Q(Shift_OUT[4])
         );
  DFFRQX2M \Shift_OUT_reg[3]  ( .D(N27), .CK(CLK), .RN(RST), .Q(Shift_OUT[3])
         );
  DFFRQX2M \Shift_OUT_reg[2]  ( .D(N26), .CK(CLK), .RN(RST), .Q(Shift_OUT[2])
         );
  DFFRQX2M \Shift_OUT_reg[1]  ( .D(N25), .CK(CLK), .RN(RST), .Q(Shift_OUT[1])
         );
  DFFRQX2M \Shift_OUT_reg[0]  ( .D(N24), .CK(CLK), .RN(RST), .Q(Shift_OUT[0])
         );
  AOI22XLM U3 ( .A0(A[5]), .A1(n6), .B0(A[7]), .B1(n10), .Y(n7) );
  AOI22XLM U4 ( .A0(B[5]), .A1(n5), .B0(B[7]), .B1(n9), .Y(n8) );
  AOI22XLM U5 ( .A0(A[3]), .A1(n6), .B0(n10), .B1(A[5]), .Y(n13) );
  AOI22XLM U6 ( .A0(B[3]), .A1(n5), .B0(n9), .B1(B[5]), .Y(n14) );
  AOI22XLM U7 ( .A0(A[4]), .A1(n6), .B0(n10), .B1(A[6]), .Y(n11) );
  AOI22XLM U8 ( .A0(B[4]), .A1(n5), .B0(n9), .B1(B[6]), .Y(n12) );
  AOI22XLM U9 ( .A0(A[2]), .A1(n6), .B0(A[4]), .B1(n10), .Y(n15) );
  AOI22XLM U10 ( .A0(B[2]), .A1(n5), .B0(B[4]), .B1(n9), .Y(n16) );
  AOI22XLM U11 ( .A0(A[0]), .A1(n6), .B0(A[2]), .B1(n10), .Y(n19) );
  AOI22XLM U12 ( .A0(B[0]), .A1(n5), .B0(B[2]), .B1(n9), .Y(n20) );
  AOI22XLM U13 ( .A0(A[1]), .A1(n6), .B0(A[3]), .B1(n10), .Y(n17) );
  AOI22XLM U14 ( .A0(B[1]), .A1(n5), .B0(B[3]), .B1(n9), .Y(n18) );
  AOI22XLM U15 ( .A0(B[6]), .A1(n5), .B0(A[6]), .B1(n6), .Y(n4) );
  AOI22XLM U16 ( .A0(B[1]), .A1(n9), .B0(A[1]), .B1(n10), .Y(n21) );
  INVX2M U17 ( .A(Shift_Enable), .Y(n1) );
  NOR2X2M U18 ( .A(n2), .B(n3), .Y(n5) );
  NOR2X2M U19 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n10) );
  NOR2X2M U20 ( .A(n2), .B(ALU_FUN[0]), .Y(n9) );
  NOR2X2M U21 ( .A(n3), .B(ALU_FUN[1]), .Y(n6) );
  INVX2M U22 ( .A(ALU_FUN[1]), .Y(n2) );
  INVX2M U23 ( .A(ALU_FUN[0]), .Y(n3) );
  AOI21X2M U24 ( .A0(n7), .A1(n8), .B0(n1), .Y(N30) );
  AOI21X2M U25 ( .A0(n19), .A1(n20), .B0(n1), .Y(N25) );
  AOI21X2M U26 ( .A0(n17), .A1(n18), .B0(n1), .Y(N26) );
  AOI21X2M U27 ( .A0(n15), .A1(n16), .B0(n1), .Y(N27) );
  AOI21X2M U28 ( .A0(n13), .A1(n14), .B0(n1), .Y(N28) );
  AOI21X2M U29 ( .A0(n11), .A1(n12), .B0(n1), .Y(N29) );
  NOR2X2M U30 ( .A(n4), .B(n1), .Y(N31) );
  NOR2X2M U31 ( .A(n21), .B(n1), .Y(N24) );
endmodule


module CMP_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH2 ( A, B, ALU_FUN, CMP_Enable, 
        CLK, RST, CMP_OUT );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [1:0] CMP_OUT;
  input CMP_Enable, CLK, RST;
  wire   N18, N19, N20, N23, N24, n8, n9, n1, n2, n3, n4, n5, n6, n7, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40;

  DFFRQX2M \CMP_OUT_reg[1]  ( .D(N24), .CK(CLK), .RN(RST), .Q(CMP_OUT[1]) );
  DFFRQX2M \CMP_OUT_reg[0]  ( .D(N23), .CK(CLK), .RN(RST), .Q(CMP_OUT[0]) );
  INVXLM U3 ( .A(B[6]), .Y(n37) );
  NAND2XLM U4 ( .A(A[0]), .B(n32), .Y(n13) );
  INVXLM U5 ( .A(A[1]), .Y(n29) );
  AOI21XLM U6 ( .A0(n1), .A1(n29), .B0(B[1]), .Y(n2) );
  XNOR2XLM U7 ( .A(A[6]), .B(B[6]), .Y(n22) );
  NOR2XLM U8 ( .A(n32), .B(A[0]), .Y(n1) );
  NOR2XLM U9 ( .A(n31), .B(B[7]), .Y(n25) );
  NOR2XLM U10 ( .A(n36), .B(A[3]), .Y(n15) );
  NOR2XLM U11 ( .A(n34), .B(A[2]), .Y(n4) );
  NAND2XLM U12 ( .A(B[7]), .B(n31), .Y(n26) );
  NAND2XLM U13 ( .A(A[3]), .B(n36), .Y(n16) );
  NAND2XLM U14 ( .A(A[2]), .B(n34), .Y(n17) );
  NAND2BXLM U15 ( .AN(A[4]), .B(B[4]), .Y(n5) );
  INVXLM U16 ( .A(A[7]), .Y(n31) );
  NAND2BXLM U17 ( .AN(A[5]), .B(B[5]), .Y(n23) );
  INVXLM U18 ( .A(B[2]), .Y(n34) );
  INVXLM U19 ( .A(B[3]), .Y(n36) );
  INVX2M U20 ( .A(CMP_Enable), .Y(n38) );
  INVX2M U21 ( .A(n14), .Y(n35) );
  INVX2M U22 ( .A(n1), .Y(n33) );
  NOR3X2M U23 ( .A(n38), .B(n9), .C(n40), .Y(N23) );
  AOI22X1M U24 ( .A0(N18), .A1(n39), .B0(ALU_FUN[1]), .B1(N20), .Y(n9) );
  INVX2M U25 ( .A(A[6]), .Y(n30) );
  NOR3X2M U26 ( .A(n38), .B(n8), .C(n39), .Y(N24) );
  AOI22X1M U27 ( .A0(N19), .A1(n40), .B0(N20), .B1(ALU_FUN[0]), .Y(n8) );
  INVX2M U28 ( .A(B[0]), .Y(n32) );
  INVX2M U29 ( .A(ALU_FUN[1]), .Y(n39) );
  INVX2M U30 ( .A(ALU_FUN[0]), .Y(n40) );
  NAND2BX1M U31 ( .AN(B[4]), .B(A[4]), .Y(n18) );
  CLKNAND2X2M U32 ( .A(n18), .B(n5), .Y(n20) );
  NAND2BX1M U33 ( .AN(n4), .B(n17), .Y(n12) );
  AOI211X1M U34 ( .A0(A[1]), .A1(n33), .B0(n12), .C0(n2), .Y(n3) );
  OAI31X1M U35 ( .A0(n15), .A1(n4), .A2(n3), .B0(n16), .Y(n6) );
  OAI211X1M U36 ( .A0(n20), .A1(n6), .B0(n5), .C0(n23), .Y(n7) );
  NAND2BX1M U37 ( .AN(B[5]), .B(A[5]), .Y(n19) );
  AOI32X1M U38 ( .A0(n7), .A1(n19), .A2(n22), .B0(B[6]), .B1(n30), .Y(n10) );
  OAI21X1M U39 ( .A0(n25), .A1(n10), .B0(n26), .Y(N20) );
  OA21X1M U40 ( .A0(n13), .A1(n29), .B0(B[1]), .Y(n11) );
  AOI211X1M U41 ( .A0(n13), .A1(n29), .B0(n12), .C0(n11), .Y(n14) );
  AOI31X1M U42 ( .A0(n35), .A1(n17), .A2(n16), .B0(n15), .Y(n21) );
  OAI2B11X1M U43 ( .A1N(n21), .A0(n20), .B0(n19), .C0(n18), .Y(n24) );
  AOI32X1M U44 ( .A0(n24), .A1(n23), .A2(n22), .B0(A[6]), .B1(n37), .Y(n27) );
  AOI2B1X1M U45 ( .A1N(n27), .A0(n26), .B0(n25), .Y(n28) );
  CLKINVX1M U46 ( .A(n28), .Y(N19) );
  NOR2X1M U47 ( .A(N20), .B(N19), .Y(N18) );
endmodule



    module ALU_TOP_IN_DATA_WIDTH8_ARITHMETIC_WIDTH16_LOGIC_WIDTH8_SHIFT_WIDTH8_CMP_WIDTH2 ( 
        A, B, ALU_FUN, ALU_EN, CLK, RST, ALU_OUT, OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input ALU_EN, CLK, RST;
  output OUT_VALID;
  wire   Arith_Enable, Logic_Enable, Shift_Enable, CMP_Enable, start_reg, n1,
         n2, n3, n5, n6, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n4, n7, n40, n41, n42;
  wire   [15:0] Arith_OUT;
  wire   [7:0] Logic_OUT;
  wire   [7:0] Shift_OUT;
  wire   [1:0] CMP_OUT;

  DECODER_2x4 DEC ( .ALU_FUN(ALU_FUN[3:2]), .Arith_Enable(Arith_Enable), 
        .Logic_Enable(Logic_Enable), .Shift_Enable(Shift_Enable), .CMP_Enable(
        CMP_Enable) );
  ARITHMETIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH16 ARITH ( .A(A), .B(B), 
        .ALU_FUN(ALU_FUN[1:0]), .Arith_Enable(Arith_Enable), .CLK(CLK), .RST(
        n7), .Arith_OUT(Arith_OUT) );
  LOGIC_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8 LOGIC ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .Logic_Enable(Logic_Enable), .CLK(CLK), .RST(n7), 
        .Logic_OUT(Logic_OUT) );
  SHIFT_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH8 SHIFT ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .Shift_Enable(Shift_Enable), .CLK(CLK), .RST(n7), 
        .Shift_OUT(Shift_OUT) );
  CMP_UNIT_IN_DATA_WIDTH8_OUT_DATA_WIDTH2 CMP ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CMP_Enable(CMP_Enable), .CLK(CLK), .RST(n7), .CMP_OUT(
        CMP_OUT) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(n39), .CK(CLK), .RN(n7), .Q(ALU_OUT[15]) );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(n38), .CK(CLK), .RN(n7), .Q(ALU_OUT[14]) );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(n37), .CK(CLK), .RN(n7), .Q(ALU_OUT[13]) );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(n36), .CK(CLK), .RN(n7), .Q(ALU_OUT[12]) );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(n35), .CK(CLK), .RN(n7), .Q(ALU_OUT[11]) );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(n34), .CK(CLK), .RN(n7), .Q(ALU_OUT[10]) );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(n33), .CK(CLK), .RN(n7), .Q(ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(n32), .CK(CLK), .RN(n7), .Q(ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(n31), .CK(CLK), .RN(n7), .Q(ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(n30), .CK(CLK), .RN(n7), .Q(ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(n29), .CK(CLK), .RN(n7), .Q(ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(n28), .CK(CLK), .RN(n7), .Q(ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(n27), .CK(CLK), .RN(n7), .Q(ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(n26), .CK(CLK), .RN(n7), .Q(ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[1]  ( .D(n25), .CK(CLK), .RN(n7), .Q(ALU_OUT[1]) );
  DFFRQX2M \ALU_OUT_reg[0]  ( .D(n24), .CK(CLK), .RN(n7), .Q(ALU_OUT[0]) );
  DFFRQX2M OUT_VALID_reg ( .D(start_reg), .CK(CLK), .RN(n7), .Q(OUT_VALID) );
  DFFRX1M start_reg_reg ( .D(ALU_EN), .CK(CLK), .RN(RST), .Q(start_reg), .QN(
        n42) );
  AND2X2M U3 ( .A(n11), .B(Shift_Enable), .Y(n6) );
  NOR3BX2M U4 ( .AN(Logic_Enable), .B(n42), .C(Arith_Enable), .Y(n5) );
  NOR3X2M U5 ( .A(Arith_Enable), .B(Logic_Enable), .C(n42), .Y(n11) );
  BUFX2M U6 ( .A(n3), .Y(n4) );
  NOR2BX2M U7 ( .AN(Arith_Enable), .B(n42), .Y(n3) );
  INVX2M U8 ( .A(n10), .Y(n41) );
  NAND3BX2M U9 ( .AN(Shift_Enable), .B(n11), .C(CMP_Enable), .Y(n10) );
  INVX4M U10 ( .A(n40), .Y(n7) );
  INVX2M U11 ( .A(RST), .Y(n40) );
  NAND2X2M U12 ( .A(n1), .B(n2), .Y(n24) );
  AOI22X1M U13 ( .A0(Shift_OUT[0]), .A1(n6), .B0(ALU_OUT[0]), .B1(n42), .Y(n1)
         );
  AOI222X1M U14 ( .A0(Arith_OUT[0]), .A1(n4), .B0(CMP_OUT[0]), .B1(n41), .C0(
        Logic_OUT[0]), .C1(n5), .Y(n2) );
  NAND2X2M U15 ( .A(n8), .B(n9), .Y(n25) );
  AOI22X1M U16 ( .A0(Shift_OUT[1]), .A1(n6), .B0(ALU_OUT[1]), .B1(n42), .Y(n8)
         );
  AOI222X1M U17 ( .A0(Arith_OUT[1]), .A1(n4), .B0(CMP_OUT[1]), .B1(n41), .C0(
        Logic_OUT[1]), .C1(n5), .Y(n9) );
  NAND2X2M U18 ( .A(n12), .B(n13), .Y(n26) );
  AOI22X1M U19 ( .A0(Shift_OUT[2]), .A1(n6), .B0(ALU_OUT[2]), .B1(n42), .Y(n12) );
  AOI22X1M U20 ( .A0(Logic_OUT[2]), .A1(n5), .B0(Arith_OUT[2]), .B1(n4), .Y(
        n13) );
  NAND2X2M U21 ( .A(n14), .B(n15), .Y(n27) );
  AOI22X1M U22 ( .A0(Shift_OUT[3]), .A1(n6), .B0(ALU_OUT[3]), .B1(n42), .Y(n14) );
  AOI22X1M U23 ( .A0(Logic_OUT[3]), .A1(n5), .B0(Arith_OUT[3]), .B1(n4), .Y(
        n15) );
  NAND2X2M U24 ( .A(n16), .B(n17), .Y(n28) );
  AOI22X1M U25 ( .A0(Shift_OUT[4]), .A1(n6), .B0(ALU_OUT[4]), .B1(n42), .Y(n16) );
  AOI22X1M U26 ( .A0(Logic_OUT[4]), .A1(n5), .B0(Arith_OUT[4]), .B1(n4), .Y(
        n17) );
  NAND2X2M U27 ( .A(n18), .B(n19), .Y(n29) );
  AOI22X1M U28 ( .A0(Shift_OUT[5]), .A1(n6), .B0(ALU_OUT[5]), .B1(n42), .Y(n18) );
  AOI22X1M U29 ( .A0(Logic_OUT[5]), .A1(n5), .B0(Arith_OUT[5]), .B1(n4), .Y(
        n19) );
  NAND2X2M U30 ( .A(n20), .B(n21), .Y(n30) );
  AOI22X1M U31 ( .A0(Shift_OUT[6]), .A1(n6), .B0(ALU_OUT[6]), .B1(n42), .Y(n20) );
  AOI22X1M U32 ( .A0(Logic_OUT[6]), .A1(n5), .B0(Arith_OUT[6]), .B1(n4), .Y(
        n21) );
  NAND2X2M U33 ( .A(n22), .B(n23), .Y(n31) );
  AOI22X1M U34 ( .A0(Shift_OUT[7]), .A1(n6), .B0(ALU_OUT[7]), .B1(n42), .Y(n22) );
  AOI22X1M U35 ( .A0(Logic_OUT[7]), .A1(n5), .B0(Arith_OUT[7]), .B1(n4), .Y(
        n23) );
  AO22X1M U36 ( .A0(ALU_OUT[8]), .A1(n42), .B0(Arith_OUT[8]), .B1(n4), .Y(n32)
         );
  AO22X1M U37 ( .A0(ALU_OUT[9]), .A1(n42), .B0(Arith_OUT[9]), .B1(n4), .Y(n33)
         );
  AO22X1M U38 ( .A0(ALU_OUT[10]), .A1(n42), .B0(Arith_OUT[10]), .B1(n4), .Y(
        n34) );
  AO22X1M U39 ( .A0(ALU_OUT[11]), .A1(n42), .B0(Arith_OUT[11]), .B1(n4), .Y(
        n35) );
  AO22X1M U40 ( .A0(ALU_OUT[12]), .A1(n42), .B0(Arith_OUT[12]), .B1(n4), .Y(
        n36) );
  AO22X1M U41 ( .A0(ALU_OUT[13]), .A1(n42), .B0(Arith_OUT[13]), .B1(n4), .Y(
        n37) );
  AO22X1M U42 ( .A0(ALU_OUT[14]), .A1(n42), .B0(Arith_OUT[14]), .B1(n4), .Y(
        n38) );
  AO22X1M U43 ( .A0(ALU_OUT[15]), .A1(n42), .B0(Arith_OUT[15]), .B1(n4), .Y(
        n39) );
endmodule


module SYS_CTRL_DATA_WIDTH8_ALU_OUT_WIDTH16 ( CLK, RST, ALU_OUT, OUT_VALID, 
        RdData, RdData_Valid, RX_P_DATA, RX_D_VLD, FIFO_FULL, ALU_FUN, ALU_EN, 
        CLK_EN, Address, WrEn, RdEn, WrData, TX_P_DATA, TX_D_VLD, clk_div_en
 );
  input [15:0] ALU_OUT;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_VALID, RdData_Valid, RX_D_VLD, FIFO_FULL;
  output ALU_EN, CLK_EN, WrEn, RdEn, TX_D_VLD, clk_div_en;
  wire   rx_valid, send_cnt, result_is_alu, N152, N154, N155, N156, n8, n10,
         n11, n12, n13, n14, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n33, n34, n35, n36, n38, n39, n40, n41, n42,
         n43, n44, n45, n48, n50, n51, n54, n55, n56, n59, n60, n61, n62, n64,
         n65, n66, n68, n69, n70, n72, n73, n74, n75, n76, n77, n78, n79, n80,
         n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94,
         n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106,
         n107, n108, n109, n110, n111, n112, n113, n114, n115, n116, n117,
         n118, n119, n120, n121, n122, n123, n124, n125, n126, n127, n3, n4,
         n5, n6, n7, n9, n15, n31, n32, n37, n46, n47, n49, n52, n53, n57, n58,
         n63, n67, n71, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137;
  wire   [7:0] rx_sample;
  wire   [2:0] current_state;
  wire   [1:0] frame_cnt;
  wire   [7:0] read_data_reg;

  DFFRQX2M \Address_reg[1]  ( .D(n119), .CK(CLK), .RN(n9), .Q(Address[1]) );
  DFFRQX2M \TX_P_DATA_reg[7]  ( .D(n97), .CK(CLK), .RN(n7), .Q(TX_P_DATA[7])
         );
  DFFRQX2M \TX_P_DATA_reg[6]  ( .D(n98), .CK(CLK), .RN(n7), .Q(TX_P_DATA[6])
         );
  DFFRQX2M \TX_P_DATA_reg[5]  ( .D(n99), .CK(CLK), .RN(n9), .Q(TX_P_DATA[5])
         );
  DFFRQX2M \TX_P_DATA_reg[4]  ( .D(n100), .CK(CLK), .RN(n9), .Q(TX_P_DATA[4])
         );
  DFFRQX2M \TX_P_DATA_reg[3]  ( .D(n101), .CK(CLK), .RN(n9), .Q(TX_P_DATA[3])
         );
  DFFRQX2M \TX_P_DATA_reg[2]  ( .D(n102), .CK(CLK), .RN(n9), .Q(TX_P_DATA[2])
         );
  DFFRQX2M \TX_P_DATA_reg[1]  ( .D(n103), .CK(CLK), .RN(n9), .Q(TX_P_DATA[1])
         );
  DFFRQX2M \TX_P_DATA_reg[0]  ( .D(n104), .CK(CLK), .RN(n9), .Q(TX_P_DATA[0])
         );
  DFFRQX2M TX_D_VLD_reg ( .D(N156), .CK(CLK), .RN(n7), .Q(TX_D_VLD) );
  DFFRQX2M result_is_alu_reg ( .D(n122), .CK(CLK), .RN(n7), .Q(result_is_alu)
         );
  DFFRQX2M \Address_reg[2]  ( .D(n118), .CK(CLK), .RN(n9), .Q(Address[2]) );
  DFFRQX2M \Address_reg[3]  ( .D(n117), .CK(CLK), .RN(n9), .Q(Address[3]) );
  DFFRQX2M \frame_cnt_reg[1]  ( .D(n123), .CK(CLK), .RN(n9), .Q(frame_cnt[1])
         );
  DFFRQX2M \Address_reg[0]  ( .D(n120), .CK(CLK), .RN(n9), .Q(Address[0]) );
  DFFRQX2M \frame_cnt_reg[0]  ( .D(n127), .CK(CLK), .RN(n6), .Q(frame_cnt[0])
         );
  DFFRQX2M \ALU_FUN_reg[3]  ( .D(n105), .CK(CLK), .RN(n15), .Q(ALU_FUN[3]) );
  DFFRQX2M send_cnt_reg ( .D(n121), .CK(CLK), .RN(n7), .Q(send_cnt) );
  DFFRQX2M \current_state_reg[2]  ( .D(n126), .CK(CLK), .RN(n6), .Q(
        current_state[2]) );
  DFFRQX2M \ALU_FUN_reg[2]  ( .D(n106), .CK(CLK), .RN(n15), .Q(ALU_FUN[2]) );
  DFFRQX2M \current_state_reg[1]  ( .D(n124), .CK(CLK), .RN(n6), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[0]  ( .D(n125), .CK(CLK), .RN(n6), .Q(
        current_state[0]) );
  DFFRQX2M \ALU_FUN_reg[0]  ( .D(n108), .CK(CLK), .RN(n15), .Q(ALU_FUN[0]) );
  DFFRQX2M \ALU_FUN_reg[1]  ( .D(n107), .CK(CLK), .RN(n15), .Q(ALU_FUN[1]) );
  DFFRQX1M rx_valid_reg ( .D(RX_D_VLD), .CK(CLK), .RN(n6), .Q(rx_valid) );
  DFFRQX1M \rx_sample_reg[4]  ( .D(n85), .CK(CLK), .RN(n6), .Q(rx_sample[4])
         );
  DFFRQX1M \rx_sample_reg[2]  ( .D(n83), .CK(CLK), .RN(n6), .Q(rx_sample[2])
         );
  DFFRQX1M \rx_sample_reg[0]  ( .D(n81), .CK(CLK), .RN(n6), .Q(rx_sample[0])
         );
  DFFRQX1M \rx_sample_reg[7]  ( .D(n88), .CK(CLK), .RN(n6), .Q(rx_sample[7])
         );
  DFFRQX1M \rx_sample_reg[1]  ( .D(n82), .CK(CLK), .RN(n6), .Q(rx_sample[1])
         );
  DFFRQX1M \rx_sample_reg[6]  ( .D(n87), .CK(CLK), .RN(n6), .Q(rx_sample[6])
         );
  DFFRQX1M \rx_sample_reg[5]  ( .D(n86), .CK(CLK), .RN(n6), .Q(rx_sample[5])
         );
  DFFRQX1M \rx_sample_reg[3]  ( .D(n84), .CK(CLK), .RN(n6), .Q(rx_sample[3])
         );
  DFFRQX1M RdEn_reg ( .D(N152), .CK(CLK), .RN(n9), .Q(RdEn) );
  DFFRQX1M WrEn_reg ( .D(n49), .CK(CLK), .RN(n15), .Q(WrEn) );
  DFFRQX1M ALU_EN_reg ( .D(N155), .CK(CLK), .RN(n9), .Q(ALU_EN) );
  DFFRQX1M \WrData_reg[0]  ( .D(n96), .CK(CLK), .RN(n15), .Q(WrData[0]) );
  DFFRQX1M \WrData_reg[7]  ( .D(n89), .CK(CLK), .RN(n15), .Q(WrData[7]) );
  DFFRQX1M \WrData_reg[6]  ( .D(n90), .CK(CLK), .RN(n15), .Q(WrData[6]) );
  DFFRQX1M \WrData_reg[5]  ( .D(n91), .CK(CLK), .RN(n5), .Q(WrData[5]) );
  DFFRQX1M \WrData_reg[4]  ( .D(n92), .CK(CLK), .RN(n15), .Q(WrData[4]) );
  DFFRQX1M \WrData_reg[3]  ( .D(n93), .CK(CLK), .RN(n15), .Q(WrData[3]) );
  DFFRQX1M \WrData_reg[2]  ( .D(n94), .CK(CLK), .RN(n15), .Q(WrData[2]) );
  DFFRQX1M \WrData_reg[1]  ( .D(n95), .CK(CLK), .RN(n15), .Q(WrData[1]) );
  DFFRQX1M \read_data_reg_reg[7]  ( .D(n109), .CK(CLK), .RN(n7), .Q(
        read_data_reg[7]) );
  DFFRQX1M \read_data_reg_reg[6]  ( .D(n110), .CK(CLK), .RN(n7), .Q(
        read_data_reg[6]) );
  DFFRQX1M \read_data_reg_reg[5]  ( .D(n111), .CK(CLK), .RN(n7), .Q(
        read_data_reg[5]) );
  DFFRQX1M \read_data_reg_reg[4]  ( .D(n112), .CK(CLK), .RN(n7), .Q(
        read_data_reg[4]) );
  DFFRQX1M \read_data_reg_reg[3]  ( .D(n113), .CK(CLK), .RN(n7), .Q(
        read_data_reg[3]) );
  DFFRQX1M \read_data_reg_reg[2]  ( .D(n114), .CK(CLK), .RN(n7), .Q(
        read_data_reg[2]) );
  DFFRQX1M \read_data_reg_reg[1]  ( .D(n115), .CK(CLK), .RN(n7), .Q(
        read_data_reg[1]) );
  DFFRQX1M \read_data_reg_reg[0]  ( .D(n116), .CK(CLK), .RN(n7), .Q(
        read_data_reg[0]) );
  DFFRQX1M CLK_EN_reg ( .D(N154), .CK(CLK), .RN(n15), .Q(CLK_EN) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
  BUFX2M U5 ( .A(RX_D_VLD), .Y(n3) );
  INVX2M U6 ( .A(n77), .Y(n130) );
  INVX2M U7 ( .A(n54), .Y(n47) );
  INVX2M U8 ( .A(n8), .Y(n49) );
  BUFX2M U9 ( .A(n4), .Y(n9) );
  BUFX2M U10 ( .A(n4), .Y(n7) );
  BUFX2M U11 ( .A(n4), .Y(n6) );
  BUFX2M U12 ( .A(n5), .Y(n15) );
  NOR2X2M U13 ( .A(n136), .B(n30), .Y(n13) );
  INVX2M U14 ( .A(n55), .Y(n31) );
  INVX2M U15 ( .A(N156), .Y(n32) );
  NAND3X2M U16 ( .A(n128), .B(n58), .C(n65), .Y(n59) );
  AO21XLM U17 ( .A0(n39), .A1(n40), .B0(n35), .Y(n34) );
  NAND3X2M U18 ( .A(n135), .B(n133), .C(n134), .Y(n77) );
  INVX2M U19 ( .A(n33), .Y(n131) );
  INVX2M U20 ( .A(n38), .Y(n132) );
  AND2X2M U21 ( .A(n39), .B(n38), .Y(n42) );
  OAI32X1M U22 ( .A0(n78), .A1(n42), .A2(n47), .B0(n129), .B1(n54), .Y(n127)
         );
  NAND2X2M U23 ( .A(n129), .B(n137), .Y(n78) );
  OAI32X1M U24 ( .A0(n38), .A1(n47), .A2(n129), .B0(n137), .B1(n54), .Y(n123)
         );
  NAND2BX2M U25 ( .AN(n43), .B(n80), .Y(n8) );
  OAI21X2M U26 ( .A0(n39), .A1(n129), .B0(n38), .Y(n80) );
  OAI211X2M U27 ( .A0(n42), .A1(n43), .B0(n77), .C0(n79), .Y(n54) );
  NOR3X2M U28 ( .A(n57), .B(n71), .C(n70), .Y(n60) );
  INVX2M U29 ( .A(N155), .Y(n46) );
  NAND2X2M U30 ( .A(n40), .B(n51), .Y(n62) );
  NAND2X2M U31 ( .A(n51), .B(n46), .Y(N154) );
  BUFX2M U32 ( .A(RST), .Y(n4) );
  BUFX2M U33 ( .A(RST), .Y(n5) );
  NOR4BX1M U34 ( .AN(n75), .B(n14), .C(N155), .D(n76), .Y(n55) );
  OAI32X1M U35 ( .A0(n129), .A1(n39), .A2(n43), .B0(n44), .B1(n134), .Y(n76)
         );
  AOI221XLM U36 ( .A0(n130), .A1(rx_valid), .B0(send_cnt), .B1(N156), .C0(n48), 
        .Y(n75) );
  NOR3X2M U37 ( .A(current_state[0]), .B(FIFO_FULL), .C(n44), .Y(N156) );
  NOR4BX1M U38 ( .AN(n74), .B(rx_sample[1]), .C(rx_sample[5]), .D(n55), .Y(n65) );
  NOR3X2M U39 ( .A(n70), .B(n67), .C(n53), .Y(n74) );
  OAI32X1M U40 ( .A0(n44), .A1(send_cnt), .A2(n45), .B0(n136), .B1(n37), .Y(
        n121) );
  INVX2M U41 ( .A(n45), .Y(n37) );
  NOR3BX2M U42 ( .AN(n30), .B(n48), .C(n130), .Y(n45) );
  NOR2X2M U43 ( .A(n32), .B(result_is_alu), .Y(n14) );
  OAI221X1M U44 ( .A0(n55), .A1(n56), .B0(n135), .B1(n31), .C0(n59), .Y(n124)
         );
  AOI31X2M U45 ( .A0(n60), .A1(rx_sample[0]), .A2(n61), .B0(n62), .Y(n56) );
  NOR3X2M U46 ( .A(n58), .B(rx_sample[6]), .C(rx_sample[2]), .Y(n61) );
  OAI211X2M U47 ( .A0(n134), .A1(n31), .B0(n64), .C0(n59), .Y(n125) );
  OAI31X1M U48 ( .A0(n66), .A1(n132), .A2(n68), .B0(n31), .Y(n64) );
  NOR3BX2M U49 ( .AN(n60), .B(n69), .C(rx_sample[0]), .Y(n66) );
  NAND3X2M U50 ( .A(n58), .B(n53), .C(n67), .Y(n69) );
  OAI211X2M U51 ( .A0(n133), .A1(n31), .B0(n72), .C0(n73), .Y(n126) );
  OAI21X2M U52 ( .A0(n132), .A1(n62), .B0(n31), .Y(n72) );
  AOI31X2M U53 ( .A0(rx_sample[0]), .A1(rx_sample[4]), .A2(n65), .B0(n68), .Y(
        n73) );
  NAND2X2M U54 ( .A(result_is_alu), .B(N156), .Y(n30) );
  OAI2BB2X1M U55 ( .B0(n50), .B1(n51), .A0N(result_is_alu), .A1N(n50), .Y(n122) );
  NOR3X2M U56 ( .A(n130), .B(n13), .C(n48), .Y(n50) );
  NAND2X2M U57 ( .A(n28), .B(n29), .Y(n104) );
  AOI22X1M U58 ( .A0(read_data_reg[0]), .A1(n14), .B0(TX_P_DATA[0]), .B1(n32), 
        .Y(n28) );
  AOI22X1M U59 ( .A0(ALU_OUT[0]), .A1(n12), .B0(ALU_OUT[8]), .B1(n13), .Y(n29)
         );
  NAND2X2M U60 ( .A(n26), .B(n27), .Y(n103) );
  AOI22X1M U61 ( .A0(read_data_reg[1]), .A1(n14), .B0(TX_P_DATA[1]), .B1(n32), 
        .Y(n26) );
  AOI22X1M U62 ( .A0(ALU_OUT[1]), .A1(n12), .B0(ALU_OUT[9]), .B1(n13), .Y(n27)
         );
  NAND2X2M U63 ( .A(n24), .B(n25), .Y(n102) );
  AOI22X1M U64 ( .A0(read_data_reg[2]), .A1(n14), .B0(TX_P_DATA[2]), .B1(n32), 
        .Y(n24) );
  AOI22X1M U65 ( .A0(ALU_OUT[2]), .A1(n12), .B0(ALU_OUT[10]), .B1(n13), .Y(n25) );
  NAND2X2M U66 ( .A(n22), .B(n23), .Y(n101) );
  AOI22X1M U67 ( .A0(read_data_reg[3]), .A1(n14), .B0(TX_P_DATA[3]), .B1(n32), 
        .Y(n22) );
  AOI22X1M U68 ( .A0(ALU_OUT[3]), .A1(n12), .B0(ALU_OUT[11]), .B1(n13), .Y(n23) );
  NAND2X2M U69 ( .A(n20), .B(n21), .Y(n100) );
  AOI22X1M U70 ( .A0(read_data_reg[4]), .A1(n14), .B0(TX_P_DATA[4]), .B1(n32), 
        .Y(n20) );
  AOI22X1M U71 ( .A0(ALU_OUT[4]), .A1(n12), .B0(ALU_OUT[12]), .B1(n13), .Y(n21) );
  NAND2X2M U72 ( .A(n18), .B(n19), .Y(n99) );
  AOI22X1M U73 ( .A0(read_data_reg[5]), .A1(n14), .B0(TX_P_DATA[5]), .B1(n32), 
        .Y(n18) );
  AOI22X1M U74 ( .A0(ALU_OUT[5]), .A1(n12), .B0(ALU_OUT[13]), .B1(n13), .Y(n19) );
  NAND2X2M U75 ( .A(n16), .B(n17), .Y(n98) );
  AOI22X1M U76 ( .A0(read_data_reg[6]), .A1(n14), .B0(TX_P_DATA[6]), .B1(n32), 
        .Y(n16) );
  AOI22X1M U77 ( .A0(ALU_OUT[6]), .A1(n12), .B0(ALU_OUT[14]), .B1(n13), .Y(n17) );
  NAND2X2M U78 ( .A(n10), .B(n11), .Y(n97) );
  AOI22X1M U79 ( .A0(read_data_reg[7]), .A1(n14), .B0(TX_P_DATA[7]), .B1(n32), 
        .Y(n10) );
  AOI22X1M U80 ( .A0(ALU_OUT[7]), .A1(n12), .B0(ALU_OUT[15]), .B1(n13), .Y(n11) );
  NOR2X2M U81 ( .A(n41), .B(N152), .Y(n35) );
  AOI211X2M U82 ( .A0(n38), .A1(frame_cnt[0]), .B0(n42), .C0(n43), .Y(n41) );
  NOR2BX2M U83 ( .AN(RdData_Valid), .B(n40), .Y(n33) );
  OAI2BB2X1M U84 ( .B0(n79), .B1(n137), .A0N(rx_valid), .A1N(n68), .Y(N155) );
  OAI2B1X2M U85 ( .A1N(OUT_VALID), .A0(n51), .B0(n131), .Y(n48) );
  NOR3X2M U86 ( .A(current_state[0]), .B(current_state[1]), .C(n133), .Y(n68)
         );
  NOR2X2M U87 ( .A(n30), .B(send_cnt), .Y(n12) );
  NAND3X2M U88 ( .A(current_state[0]), .B(n135), .C(current_state[2]), .Y(n51)
         );
  NAND3X2M U89 ( .A(n134), .B(n133), .C(current_state[1]), .Y(n40) );
  NAND3X2M U90 ( .A(current_state[0]), .B(n133), .C(current_state[1]), .Y(n38)
         );
  INVX2M U91 ( .A(current_state[2]), .Y(n133) );
  OAI2BB2X1M U92 ( .B0(n71), .B1(n34), .A0N(Address[1]), .A1N(n35), .Y(n119)
         );
  OAI2BB2X1M U93 ( .B0(n67), .B1(n34), .A0N(Address[2]), .A1N(n35), .Y(n118)
         );
  OAI2BB2X1M U94 ( .B0(n63), .B1(n34), .A0N(Address[3]), .A1N(n35), .Y(n117)
         );
  NAND3X2M U95 ( .A(n135), .B(n133), .C(current_state[0]), .Y(n39) );
  INVX2M U96 ( .A(current_state[0]), .Y(n134) );
  INVX2M U97 ( .A(current_state[1]), .Y(n135) );
  NAND2X2M U98 ( .A(current_state[2]), .B(current_state[1]), .Y(n44) );
  NAND2X2M U99 ( .A(rx_valid), .B(n137), .Y(n43) );
  NAND3X2M U100 ( .A(rx_valid), .B(n129), .C(n132), .Y(n79) );
  INVX2M U101 ( .A(frame_cnt[0]), .Y(n129) );
  INVX2M U102 ( .A(frame_cnt[1]), .Y(n137) );
  AO21XLM U103 ( .A0(Address[0]), .A1(n35), .B0(n36), .Y(n120) );
  OAI32X1M U104 ( .A0(n129), .A1(n35), .A2(n38), .B0(n34), .B1(n128), .Y(n36)
         );
  NOR2BX2M U105 ( .AN(rx_valid), .B(n40), .Y(N152) );
  OAI2BB2X1M U106 ( .B0(n8), .B1(n128), .A0N(WrData[0]), .A1N(n8), .Y(n96) );
  OAI2BB2X1M U107 ( .B0(n57), .B1(n8), .A0N(WrData[5]), .A1N(n8), .Y(n91) );
  OAI2BB2X1M U108 ( .B0(n52), .B1(n8), .A0N(WrData[7]), .A1N(n8), .Y(n89) );
  OAI2BB2X1M U109 ( .B0(n71), .B1(n8), .A0N(WrData[1]), .A1N(n8), .Y(n95) );
  OAI2BB2X1M U110 ( .B0(n67), .B1(n8), .A0N(WrData[2]), .A1N(n8), .Y(n94) );
  OAI2BB2X1M U111 ( .B0(n63), .B1(n8), .A0N(WrData[3]), .A1N(n8), .Y(n93) );
  OAI2BB2X1M U112 ( .B0(n58), .B1(n8), .A0N(WrData[4]), .A1N(n8), .Y(n92) );
  OAI2BB2X1M U113 ( .B0(n53), .B1(n8), .A0N(WrData[6]), .A1N(n8), .Y(n90) );
  NAND3X2M U114 ( .A(rx_sample[7]), .B(rx_sample[3]), .C(n130), .Y(n70) );
  OAI2BB2X1M U115 ( .B0(n3), .B1(n52), .A0N(RX_P_DATA[7]), .A1N(n3), .Y(n88)
         );
  OAI2BB2X1M U116 ( .B0(n3), .B1(n57), .A0N(RX_P_DATA[5]), .A1N(n3), .Y(n86)
         );
  OAI2BB2X1M U117 ( .B0(n46), .B1(n63), .A0N(ALU_FUN[3]), .A1N(n46), .Y(n105)
         );
  OAI2BB2X1M U118 ( .B0(n3), .B1(n63), .A0N(RX_P_DATA[3]), .A1N(n3), .Y(n84)
         );
  OAI2BB2X1M U119 ( .B0(n46), .B1(n128), .A0N(ALU_FUN[0]), .A1N(n46), .Y(n108)
         );
  OAI2BB2X1M U120 ( .B0(n3), .B1(n128), .A0N(RX_P_DATA[0]), .A1N(n3), .Y(n81)
         );
  OAI2BB2X1M U121 ( .B0(n3), .B1(n53), .A0N(RX_P_DATA[6]), .A1N(n3), .Y(n87)
         );
  OAI2BB2X1M U122 ( .B0(n46), .B1(n71), .A0N(ALU_FUN[1]), .A1N(n46), .Y(n107)
         );
  OAI2BB2X1M U123 ( .B0(n46), .B1(n67), .A0N(ALU_FUN[2]), .A1N(n46), .Y(n106)
         );
  OAI2BB2X1M U124 ( .B0(n3), .B1(n71), .A0N(RX_P_DATA[1]), .A1N(n3), .Y(n82)
         );
  OAI2BB2X1M U125 ( .B0(n3), .B1(n67), .A0N(RX_P_DATA[2]), .A1N(n3), .Y(n83)
         );
  OAI2BB2X1M U126 ( .B0(n3), .B1(n58), .A0N(RX_P_DATA[4]), .A1N(n3), .Y(n85)
         );
  INVX2M U127 ( .A(rx_sample[2]), .Y(n67) );
  INVX2M U128 ( .A(rx_sample[4]), .Y(n58) );
  INVX2M U129 ( .A(rx_sample[1]), .Y(n71) );
  INVX2M U130 ( .A(rx_sample[0]), .Y(n128) );
  INVX2M U131 ( .A(rx_sample[6]), .Y(n53) );
  INVX2M U132 ( .A(rx_sample[5]), .Y(n57) );
  INVX2M U133 ( .A(send_cnt), .Y(n136) );
  AO22X1M U134 ( .A0(n131), .A1(read_data_reg[0]), .B0(RdData[0]), .B1(n33), 
        .Y(n116) );
  AO22X1M U136 ( .A0(n131), .A1(read_data_reg[1]), .B0(RdData[1]), .B1(n33), 
        .Y(n115) );
  AO22X1M U137 ( .A0(n131), .A1(read_data_reg[2]), .B0(RdData[2]), .B1(n33), 
        .Y(n114) );
  AO22X1M U138 ( .A0(n131), .A1(read_data_reg[3]), .B0(RdData[3]), .B1(n33), 
        .Y(n113) );
  AO22X1M U139 ( .A0(n131), .A1(read_data_reg[4]), .B0(RdData[4]), .B1(n33), 
        .Y(n112) );
  AO22X1M U140 ( .A0(n131), .A1(read_data_reg[5]), .B0(RdData[5]), .B1(n33), 
        .Y(n111) );
  AO22X1M U141 ( .A0(n131), .A1(read_data_reg[6]), .B0(RdData[6]), .B1(n33), 
        .Y(n110) );
  AO22X1M U142 ( .A0(n131), .A1(read_data_reg[7]), .B0(RdData[7]), .B1(n33), 
        .Y(n109) );
  INVX2M U143 ( .A(rx_sample[3]), .Y(n63) );
  INVX2M U144 ( .A(rx_sample[7]), .Y(n52) );
endmodule


module SYS_TOP ( RST_N, UART_CLK, REF_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input RST_N, UART_CLK, REF_CLK, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   SYNC_REF_RST, SYNC_UART_RST, UART_RX_V_OUT, UART_RX_V_SYNC,
         UART_TX_VLD, UART_TX_Busy_PULSE, TX_CLK, FIFO_FULL, UART_TX_EMPTY,
         UART_TX_Busy, RX_CLK, CLKG_EN, ALU_CLK, RF_WrEn, RF_RdEn,
         RF_RdData_VLD, ALU_EN, ALU_OUT_VLD, n1, n2, n3, n4, n5, n6, n7;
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

  TLATNTSCAX2M u_icg ( .E(CLKG_EN), .SE(1'b0), .CK(REF_CLK), .ECK(ALU_CLK) );
  RST_SYNC_NUM_STAGES2_0 rst_sync1 ( .RST(RST_N), .CLK(REF_CLK), .SYNC_RST(
        SYNC_REF_RST) );
  RST_SYNC_NUM_STAGES2_1 rst_sync2 ( .RST(RST_N), .CLK(UART_CLK), .SYNC_RST(
        SYNC_UART_RST) );
  DATA_SYNC_NUM_STAGES2_BUS_WIDTH8 data_sync ( .unsync_bus(UART_RX_OUT), 
        .bus_enable(UART_RX_V_OUT), .CLK(REF_CLK), .RST(n6), .sync_bus(
        UART_RX_SYNC), .enable_pulse(UART_RX_V_SYNC) );
  ASYNC_FIFO_DATA_WIDTH8_FIFO_DEPTH8_PTR_WIDTH4 fifo ( .W_INC(UART_TX_VLD), 
        .R_INC(UART_TX_Busy_PULSE), .W_CLK(REF_CLK), .R_CLK(TX_CLK), .W_RST(n6), .R_RST(n4), .WR_DATA(UART_TX_IN), .RD_DATA(UART_TX_SYNC), .FULL(FIFO_FULL), 
        .EMPTY(UART_TX_EMPTY) );
  PULSE_GEN pulse_gen ( .CLK(TX_CLK), .RST(n4), .LVL_SIG(UART_TX_Busy), 
        .PULSE_SIG(UART_TX_Busy_PULSE) );
  CLK_Divider_DIV_RATIO_WIDTH8_0 tx_clk_div ( .i_div_ratio(DIV_RATIO), 
        .i_ref_clk(UART_CLK), .i_rst_n(n4), .i_clk_en(1'b1), .o_div_clk(TX_CLK) );
  MUX_CLKDIV_DIV_RATIO_WIDTH8 mux ( .prescale(UART_Config[7:2]), 
        .mux_div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, DIV_RATIO_RX[3:0]})
         );
  CLK_Divider_DIV_RATIO_WIDTH8_1 rx_clk_div ( .i_div_ratio({1'b0, 1'b0, 1'b0, 
        1'b0, DIV_RATIO_RX[3:0]}), .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(1'b1), .o_div_clk(RX_CLK) );
  UART_TOP_DATA_WIDTH8 uart ( .TX_CLK(TX_CLK), .TX_IN_V(n1), .TX_IN_P(
        UART_TX_SYNC), .RST(n4), .RX_CLK(RX_CLK), .prescale(UART_Config[7:2]), 
        .RX_IN_S(UART_RX_IN), .PAR_EN(UART_Config[0]), .PAR_TYPE(
        UART_Config[1]), .TX_OUT_S(UART_TX_O), .TX_OUT_V(UART_TX_Busy), 
        .RX_OUT_P(UART_RX_OUT), .RX_OUT_V(UART_RX_V_OUT), .parity_error(
        parity_error), .framing_error(framing_error) );
  Regfile_8x16_DATA_WIDTH8_ADDR_WIDTH4 regfile ( .WrEn(RF_WrEn), .RdEn(RF_RdEn), .CLK(REF_CLK), .RST(n6), .WrData(RF_WrData), .Address({RF_Address[3:2], n3, 
        n2}), .RdData_Valid(RF_RdData_VLD), .RdData(RF_RdData), .Reg0(
        Operand_A), .Reg1(Operand_B), .Reg2(UART_Config), .Reg3(DIV_RATIO) );
  ALU_TOP_IN_DATA_WIDTH8_ARITHMETIC_WIDTH16_LOGIC_WIDTH8_SHIFT_WIDTH8_CMP_WIDTH2 alu ( 
        .A(Operand_A), .B(Operand_B), .ALU_FUN(ALU_FUN), .ALU_EN(ALU_EN), 
        .CLK(ALU_CLK), .RST(n6), .ALU_OUT(ALU_OUT), .OUT_VALID(ALU_OUT_VLD) );
  SYS_CTRL_DATA_WIDTH8_ALU_OUT_WIDTH16 cntrl ( .CLK(REF_CLK), .RST(n6), 
        .ALU_OUT(ALU_OUT), .OUT_VALID(ALU_OUT_VLD), .RdData(RF_RdData), 
        .RdData_Valid(RF_RdData_VLD), .RX_P_DATA(UART_RX_SYNC), .RX_D_VLD(
        UART_RX_V_SYNC), .FIFO_FULL(FIFO_FULL), .ALU_FUN(ALU_FUN), .ALU_EN(
        ALU_EN), .CLK_EN(CLKG_EN), .Address(RF_Address), .WrEn(RF_WrEn), 
        .RdEn(RF_RdEn), .WrData(RF_WrData), .TX_P_DATA(UART_TX_IN), .TX_D_VLD(
        UART_TX_VLD) );
  INVX2M U3 ( .A(n7), .Y(n6) );
  INVX2M U4 ( .A(UART_TX_EMPTY), .Y(n1) );
  BUFX2M U5 ( .A(RF_Address[0]), .Y(n2) );
  BUFX2M U6 ( .A(RF_Address[1]), .Y(n3) );
  INVX2M U7 ( .A(SYNC_REF_RST), .Y(n7) );
  INVX4M U8 ( .A(n5), .Y(n4) );
  INVX2M U9 ( .A(SYNC_UART_RST), .Y(n5) );
endmodule

