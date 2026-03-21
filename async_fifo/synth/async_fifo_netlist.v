module fifo_mem ( wr_clk, rd_clk, wr_en, rd_en, wr_addr, rd_addr, wr_data,
        rd_data );
  input [3:0] wr_addr;
  input [3:0] rd_addr;
  input [7:0] wr_data;
  output [7:0] rd_data;
  input wr_clk, rd_clk, wr_en, rd_en;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13,
         \mem[0][7] , \mem[0][6] , \mem[0][5] , \mem[0][4] , \mem[0][3] ,
         \mem[0][2] , \mem[0][1] , \mem[0][0] , \mem[1][7] , \mem[1][6] ,
         \mem[1][5] , \mem[1][4] , \mem[1][3] , \mem[1][2] , \mem[1][1] ,
         \mem[1][0] , \mem[2][7] , \mem[2][6] , \mem[2][5] , \mem[2][4] ,
         \mem[2][3] , \mem[2][2] , \mem[2][1] , \mem[2][0] , \mem[3][7] ,
         \mem[3][6] , \mem[3][5] , \mem[3][4] , \mem[3][3] , \mem[3][2] ,
         \mem[3][1] , \mem[3][0] , \mem[4][7] , \mem[4][6] , \mem[4][5] ,
         \mem[4][4] , \mem[4][3] , \mem[4][2] , \mem[4][1] , \mem[4][0] ,
         \mem[5][7] , \mem[5][6] , \mem[5][5] , \mem[5][4] , \mem[5][3] ,
         \mem[5][2] , \mem[5][1] , \mem[5][0] , \mem[6][7] , \mem[6][6] ,
         \mem[6][5] , \mem[6][4] , \mem[6][3] , \mem[6][2] , \mem[6][1] ,
         \mem[6][0] , \mem[7][7] , \mem[7][6] , \mem[7][5] , \mem[7][4] ,
         \mem[7][3] , \mem[7][2] , \mem[7][1] , \mem[7][0] , \mem[8][7] ,
         \mem[8][6] , \mem[8][5] , \mem[8][4] , \mem[8][3] , \mem[8][2] ,
         \mem[8][1] , \mem[8][0] , \mem[9][7] , \mem[9][6] , \mem[9][5] ,
         \mem[9][4] , \mem[9][3] , \mem[9][2] , \mem[9][1] , \mem[9][0] ,
         \mem[10][7] , \mem[10][6] , \mem[10][5] , \mem[10][4] , \mem[10][3] ,
         \mem[10][2] , \mem[10][1] , \mem[10][0] , \mem[11][7] , \mem[11][6] ,
         \mem[11][5] , \mem[11][4] , \mem[11][3] , \mem[11][2] , \mem[11][1] ,
         \mem[11][0] , \mem[12][7] , \mem[12][6] , \mem[12][5] , \mem[12][4] ,
         \mem[12][3] , \mem[12][2] , \mem[12][1] , \mem[12][0] , \mem[13][7] ,
         \mem[13][6] , \mem[13][5] , \mem[13][4] , \mem[13][3] , \mem[13][2] ,
         \mem[13][1] , \mem[13][0] , \mem[14][7] , \mem[14][6] , \mem[14][5] ,
         \mem[14][4] , \mem[14][3] , \mem[14][2] , \mem[14][1] , \mem[14][0] ,
         \mem[15][7] , \mem[15][6] , \mem[15][5] , \mem[15][4] , \mem[15][3] ,
         \mem[15][2] , \mem[15][1] , \mem[15][0] , N14, N15, N16, N17, N18,
         N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31, N32,
         N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45, N46,
         N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57, N58, N59, N60,
         N61, N62;

  \**SEQGEN**  \rd_data_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(N14), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[7]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(N15), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[6]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(N16), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[5]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(N17), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[4]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(N18), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[3]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N19), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[2]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N20), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[1]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \rd_data_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N21), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(rd_data[0]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(rd_en) );
  \**SEQGEN**  \mem_reg[0][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[0][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[0][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N54) );
  \**SEQGEN**  \mem_reg[1][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[1][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[1][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N53) );
  \**SEQGEN**  \mem_reg[2][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[2][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[2][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N52) );
  \**SEQGEN**  \mem_reg[3][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[3][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[3][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N51) );
  \**SEQGEN**  \mem_reg[4][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[4][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[4][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N50) );
  \**SEQGEN**  \mem_reg[5][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[5][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[5][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N49) );
  \**SEQGEN**  \mem_reg[6][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[6][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[6][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N48) );
  \**SEQGEN**  \mem_reg[7][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[7][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[7][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N47) );
  \**SEQGEN**  \mem_reg[8][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[8][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[8][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N46) );
  \**SEQGEN**  \mem_reg[9][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[9][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[9][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N45) );
  \**SEQGEN**  \mem_reg[10][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[10][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[10][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N44) );
  \**SEQGEN**  \mem_reg[11][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[11][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[11][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N43) );
  \**SEQGEN**  \mem_reg[12][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[12][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[12][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N42) );
  \**SEQGEN**  \mem_reg[13][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[13][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[13][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N41) );
  \**SEQGEN**  \mem_reg[14][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[14][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[14][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N40) );
  \**SEQGEN**  \mem_reg[15][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[7]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][7] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[6]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][6] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[5]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][5] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][4] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][3] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][2] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][1] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  \**SEQGEN**  \mem_reg[15][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        wr_data[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(
        \mem[15][0] ), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(N39) );
  GTECH_AND2 C297 ( .A(wr_addr[2]), .B(wr_addr[3]), .Z(N55) );
  GTECH_AND2 C298 ( .A(N0), .B(wr_addr[3]), .Z(N56) );
  GTECH_NOT I_0 ( .A(wr_addr[2]), .Z(N0) );
  GTECH_AND2 C299 ( .A(wr_addr[2]), .B(N1), .Z(N57) );
  GTECH_NOT I_1 ( .A(wr_addr[3]), .Z(N1) );
  GTECH_AND2 C300 ( .A(N2), .B(N3), .Z(N58) );
  GTECH_NOT I_2 ( .A(wr_addr[2]), .Z(N2) );
  GTECH_NOT I_3 ( .A(wr_addr[3]), .Z(N3) );
  GTECH_AND2 C301 ( .A(wr_addr[0]), .B(wr_addr[1]), .Z(N59) );
  GTECH_AND2 C302 ( .A(N4), .B(wr_addr[1]), .Z(N60) );
  GTECH_NOT I_4 ( .A(wr_addr[0]), .Z(N4) );
  GTECH_AND2 C303 ( .A(wr_addr[0]), .B(N5), .Z(N61) );
  GTECH_NOT I_5 ( .A(wr_addr[1]), .Z(N5) );
  GTECH_AND2 C304 ( .A(N6), .B(N7), .Z(N62) );
  GTECH_NOT I_6 ( .A(wr_addr[0]), .Z(N6) );
  GTECH_NOT I_7 ( .A(wr_addr[1]), .Z(N7) );
  GTECH_AND2 C305 ( .A(N55), .B(N59), .Z(N38) );
  GTECH_AND2 C306 ( .A(N55), .B(N60), .Z(N37) );
  GTECH_AND2 C307 ( .A(N55), .B(N61), .Z(N36) );
  GTECH_AND2 C308 ( .A(N55), .B(N62), .Z(N35) );
  GTECH_AND2 C309 ( .A(N56), .B(N59), .Z(N34) );
  GTECH_AND2 C310 ( .A(N56), .B(N60), .Z(N33) );
  GTECH_AND2 C311 ( .A(N56), .B(N61), .Z(N32) );
  GTECH_AND2 C312 ( .A(N56), .B(N62), .Z(N31) );
  GTECH_AND2 C313 ( .A(N57), .B(N59), .Z(N30) );
  GTECH_AND2 C314 ( .A(N57), .B(N60), .Z(N29) );
  GTECH_AND2 C315 ( .A(N57), .B(N61), .Z(N28) );
  GTECH_AND2 C316 ( .A(N57), .B(N62), .Z(N27) );
  GTECH_AND2 C317 ( .A(N58), .B(N59), .Z(N26) );
  GTECH_AND2 C318 ( .A(N58), .B(N60), .Z(N25) );
  GTECH_AND2 C319 ( .A(N58), .B(N61), .Z(N24) );
  GTECH_AND2 C320 ( .A(N58), .B(N62), .Z(N23) );
  SELECT_OP C321 ( .DATA1({N23, N24, N25, N26, N27, N28, N29, N30, N31, N32,
        N33, N34, N35, N36, N37, N38}), .DATA2({1'b0, 1'b0, 1'b0, 1'b0, 1'b0,
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}),
        .CONTROL1(N8), .CONTROL2(N9), .Z({N54, N53, N52, N51, N50, N49, N48,
        N47, N46, N45, N44, N43, N42, N41, N40, N39}) );
  GTECH_BUF B_0 ( .A(wr_en), .Z(N8) );
  GTECH_BUF B_1 ( .A(N22), .Z(N9) );
  MUX_OP C322 ( .D0({\mem[0][0] , \mem[0][1] , \mem[0][2] , \mem[0][3] ,
        \mem[0][4] , \mem[0][5] , \mem[0][6] , \mem[0][7] }), .D1({\mem[1][0] ,
        \mem[1][1] , \mem[1][2] , \mem[1][3] , \mem[1][4] , \mem[1][5] ,
        \mem[1][6] , \mem[1][7] }), .D2({\mem[2][0] , \mem[2][1] , \mem[2][2] ,
        \mem[2][3] , \mem[2][4] , \mem[2][5] , \mem[2][6] , \mem[2][7] }),
        .D3({\mem[3][0] , \mem[3][1] , \mem[3][2] , \mem[3][3] , \mem[3][4] ,
        \mem[3][5] , \mem[3][6] , \mem[3][7] }), .D4({\mem[4][0] , \mem[4][1] ,
        \mem[4][2] , \mem[4][3] , \mem[4][4] , \mem[4][5] , \mem[4][6] ,
        \mem[4][7] }), .D5({\mem[5][0] , \mem[5][1] , \mem[5][2] , \mem[5][3] ,
        \mem[5][4] , \mem[5][5] , \mem[5][6] , \mem[5][7] }), .D6({\mem[6][0] ,
        \mem[6][1] , \mem[6][2] , \mem[6][3] , \mem[6][4] , \mem[6][5] ,
        \mem[6][6] , \mem[6][7] }), .D7({\mem[7][0] , \mem[7][1] , \mem[7][2] ,
        \mem[7][3] , \mem[7][4] , \mem[7][5] , \mem[7][6] , \mem[7][7] }),
        .D8({\mem[8][0] , \mem[8][1] , \mem[8][2] , \mem[8][3] , \mem[8][4] ,
        \mem[8][5] , \mem[8][6] , \mem[8][7] }), .D9({\mem[9][0] , \mem[9][1] ,
        \mem[9][2] , \mem[9][3] , \mem[9][4] , \mem[9][5] , \mem[9][6] ,
        \mem[9][7] }), .D10({\mem[10][0] , \mem[10][1] , \mem[10][2] ,
        \mem[10][3] , \mem[10][4] , \mem[10][5] , \mem[10][6] , \mem[10][7] }),
        .D11({\mem[11][0] , \mem[11][1] , \mem[11][2] , \mem[11][3] ,
        \mem[11][4] , \mem[11][5] , \mem[11][6] , \mem[11][7] }), .D12({
        \mem[12][0] , \mem[12][1] , \mem[12][2] , \mem[12][3] , \mem[12][4] ,
        \mem[12][5] , \mem[12][6] , \mem[12][7] }), .D13({\mem[13][0] ,
        \mem[13][1] , \mem[13][2] , \mem[13][3] , \mem[13][4] , \mem[13][5] ,
        \mem[13][6] , \mem[13][7] }), .D14({\mem[14][0] , \mem[14][1] ,
        \mem[14][2] , \mem[14][3] , \mem[14][4] , \mem[14][5] , \mem[14][6] ,
        \mem[14][7] }), .D15({\mem[15][0] , \mem[15][1] , \mem[15][2] ,
        \mem[15][3] , \mem[15][4] , \mem[15][5] , \mem[15][6] , \mem[15][7] }),
        .S0(N10), .S1(N11), .S2(N12), .S3(N13), .Z({N21, N20, N19, N18, N17,
        N16, N15, N14}) );
  GTECH_BUF B_2 ( .A(rd_addr[0]), .Z(N10) );
  GTECH_BUF B_3 ( .A(rd_addr[1]), .Z(N11) );
  GTECH_BUF B_4 ( .A(rd_addr[2]), .Z(N12) );
  GTECH_BUF B_5 ( .A(rd_addr[3]), .Z(N13) );
  GTECH_NOT I_8 ( .A(wr_en), .Z(N22) );
endmodule


module writer ( wr_clk, wr_rst_n, wr_en, rd_ptr_gray_sync, wr_ptr_gray,
        wr_addr, full, mem_wr_en );
  input [4:0] rd_ptr_gray_sync;
  output [4:0] wr_ptr_gray;
  output [3:0] wr_addr;
  input wr_clk, wr_rst_n, wr_en;
  output full, mem_wr_en;
  wire   N0, N1, N2, N3, N4, N5;
  wire   [4:0] wr_ptr_next;
  wire   [3:0] wr_ptr_gray_next;

  EQ_UNS_OP eq_42 ( .A({wr_ptr_next[4], wr_ptr_gray_next}), .B({N2, N3,
        rd_ptr_gray_sync[2:0]}), .Z(N4) );
  \**SEQGEN**  full_reg_reg ( .clear(N1), .preset(1'b0), .next_state(N4),
        .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0), .Q(full),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(1'b1) );
  \**SEQGEN**  \wr_ptr_reg[4]  ( .clear(N1), .preset(1'b0), .next_state(
        wr_ptr_next[4]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0),
        .Q(wr_ptr_gray[4]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \wr_ptr_reg[3]  ( .clear(N1), .preset(1'b0), .next_state(
        wr_ptr_next[3]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0),
        .Q(wr_addr[3]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \wr_ptr_reg[2]  ( .clear(N1), .preset(1'b0), .next_state(
        wr_ptr_next[2]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0),
        .Q(wr_addr[2]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \wr_ptr_reg[1]  ( .clear(N1), .preset(1'b0), .next_state(
        wr_ptr_next[1]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0),
        .Q(wr_addr[1]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \wr_ptr_reg[0]  ( .clear(N1), .preset(1'b0), .next_state(
        wr_ptr_next[0]), .clocked_on(wr_clk), .data_in(1'b0), .enable(1'b0),
        .Q(wr_addr[0]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  ADD_UNS_OP add_29 ( .A({wr_ptr_gray[4], wr_addr}), .B(N0), .Z(wr_ptr_next)
         );
  GTECH_AND2 C36 ( .A(wr_en), .B(N5), .Z(N0) );
  GTECH_NOT I_0 ( .A(full), .Z(N5) );
  GTECH_XOR2 C38 ( .A(wr_ptr_next[3]), .B(wr_ptr_next[4]), .Z(
        wr_ptr_gray_next[3]) );
  GTECH_XOR2 C39 ( .A(wr_ptr_next[2]), .B(wr_ptr_next[3]), .Z(
        wr_ptr_gray_next[2]) );
  GTECH_XOR2 C40 ( .A(wr_ptr_next[1]), .B(wr_ptr_next[2]), .Z(
        wr_ptr_gray_next[1]) );
  GTECH_XOR2 C41 ( .A(wr_ptr_next[0]), .B(wr_ptr_next[1]), .Z(
        wr_ptr_gray_next[0]) );
  GTECH_NOT I_1 ( .A(wr_rst_n), .Z(N1) );
  GTECH_BUF B_0 ( .A(wr_rst_n) );
  GTECH_NOT I_2 ( .A(rd_ptr_gray_sync[4]), .Z(N2) );
  GTECH_NOT I_3 ( .A(rd_ptr_gray_sync[3]), .Z(N3) );
  GTECH_XOR2 C47 ( .A(wr_addr[3]), .B(wr_ptr_gray[4]), .Z(wr_ptr_gray[3]) );
  GTECH_XOR2 C48 ( .A(wr_addr[2]), .B(wr_addr[3]), .Z(wr_ptr_gray[2]) );
  GTECH_XOR2 C49 ( .A(wr_addr[1]), .B(wr_addr[2]), .Z(wr_ptr_gray[1]) );
  GTECH_XOR2 C50 ( .A(wr_addr[0]), .B(wr_addr[1]), .Z(wr_ptr_gray[0]) );
  GTECH_AND2 C51 ( .A(wr_en), .B(N5), .Z(mem_wr_en) );
endmodule


module reader ( rd_clk, rd_rst_n, rd_en, wr_ptr_gray_sync, rd_ptr_gray,
        rd_addr, empty, mem_rd_en );
  input [4:0] wr_ptr_gray_sync;
  output [4:0] rd_ptr_gray;
  output [3:0] rd_addr;
  input rd_clk, rd_rst_n, rd_en;
  output empty, mem_rd_en;
  wire   N0, N1, N2, N3;
  wire   [4:0] rd_ptr_next;
  wire   [3:0] rd_ptr_gray_next;

  EQ_UNS_OP eq_42 ( .A({rd_ptr_next[4], rd_ptr_gray_next}), .B(
        wr_ptr_gray_sync), .Z(N2) );
  \**SEQGEN**  \rd_ptr_reg[4]  ( .clear(N1), .preset(1'b0), .next_state(
        rd_ptr_next[4]), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0),
        .Q(rd_ptr_gray[4]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \rd_ptr_reg[3]  ( .clear(N1), .preset(1'b0), .next_state(
        rd_ptr_next[3]), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0),
        .Q(rd_addr[3]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \rd_ptr_reg[2]  ( .clear(N1), .preset(1'b0), .next_state(
        rd_ptr_next[2]), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0),
        .Q(rd_addr[2]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \rd_ptr_reg[1]  ( .clear(N1), .preset(1'b0), .next_state(
        rd_ptr_next[1]), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0),
        .Q(rd_addr[1]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \rd_ptr_reg[0]  ( .clear(N1), .preset(1'b0), .next_state(
        rd_ptr_next[0]), .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0),
        .Q(rd_addr[0]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  empty_reg_reg ( .clear(1'b0), .preset(N1), .next_state(N2),
        .clocked_on(rd_clk), .data_in(1'b0), .enable(1'b0), .Q(empty),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(1'b1) );
  ADD_UNS_OP add_29 ( .A({rd_ptr_gray[4], rd_addr}), .B(N0), .Z(rd_ptr_next)
         );
  GTECH_AND2 C34 ( .A(rd_en), .B(N3), .Z(N0) );
  GTECH_NOT I_0 ( .A(empty), .Z(N3) );
  GTECH_XOR2 C36 ( .A(rd_ptr_next[3]), .B(rd_ptr_next[4]), .Z(
        rd_ptr_gray_next[3]) );
  GTECH_XOR2 C37 ( .A(rd_ptr_next[2]), .B(rd_ptr_next[3]), .Z(
        rd_ptr_gray_next[2]) );
  GTECH_XOR2 C38 ( .A(rd_ptr_next[1]), .B(rd_ptr_next[2]), .Z(
        rd_ptr_gray_next[1]) );
  GTECH_XOR2 C39 ( .A(rd_ptr_next[0]), .B(rd_ptr_next[1]), .Z(
        rd_ptr_gray_next[0]) );
  GTECH_NOT I_1 ( .A(rd_rst_n), .Z(N1) );
  GTECH_BUF B_0 ( .A(rd_rst_n) );
  GTECH_XOR2 C43 ( .A(rd_addr[3]), .B(rd_ptr_gray[4]), .Z(rd_ptr_gray[3]) );
  GTECH_XOR2 C44 ( .A(rd_addr[2]), .B(rd_addr[3]), .Z(rd_ptr_gray[2]) );
  GTECH_XOR2 C45 ( .A(rd_addr[1]), .B(rd_addr[2]), .Z(rd_ptr_gray[1]) );
  GTECH_XOR2 C46 ( .A(rd_addr[0]), .B(rd_addr[1]), .Z(rd_ptr_gray[0]) );
  GTECH_AND2 C47 ( .A(rd_en), .B(N3), .Z(mem_rd_en) );
endmodule


module sync_2ff ( clk, rst_n, async_in, sync_out );
  input [4:0] async_in;
  output [4:0] sync_out;
  input clk, rst_n;
  wire   N0;
  wire   [4:0] sync_stage;

  \**SEQGEN**  \sync_stage_reg[4]  ( .clear(N0), .preset(1'b0), .next_state(
        async_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_stage[4]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_stage_reg[3]  ( .clear(N0), .preset(1'b0), .next_state(
        async_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_stage[3]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_stage_reg[2]  ( .clear(N0), .preset(1'b0), .next_state(
        async_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_stage[2]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_stage_reg[1]  ( .clear(N0), .preset(1'b0), .next_state(
        async_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_stage[1]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_stage_reg[0]  ( .clear(N0), .preset(1'b0), .next_state(
        async_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_stage[0]), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_out_reg[4]  ( .clear(N0), .preset(1'b0), .next_state(
        sync_stage[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_out[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_out_reg[3]  ( .clear(N0), .preset(1'b0), .next_state(
        sync_stage[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_out[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_out_reg[2]  ( .clear(N0), .preset(1'b0), .next_state(
        sync_stage[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_out[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_out_reg[1]  ( .clear(N0), .preset(1'b0), .next_state(
        sync_stage[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_out[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \sync_out_reg[0]  ( .clear(N0), .preset(1'b0), .next_state(
        sync_stage[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        sync_out[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  GTECH_NOT I_0 ( .A(rst_n), .Z(N0) );
endmodule


module async_fifo ( wr_clk, wr_rst_n, rd_clk, rd_rst_n, wr_data, wr_en, full,
        rd_data, rd_en, empty );
  input [7:0] wr_data;
  output [7:0] rd_data;
  input wr_clk, wr_rst_n, rd_clk, rd_rst_n, wr_en, rd_en;
  output full, empty;
  wire   mem_wr_en, mem_rd_en;
  wire   [3:0] mem_wr_addr;
  wire   [3:0] mem_rd_addr;
  wire   [4:0] wr_ptr_gray_sync;
  wire   [4:0] wr_ptr_gray;
  wire   [4:0] rd_ptr_gray_sync;
  wire   [4:0] rd_ptr_gray;

  fifo_mem u_mem ( .wr_clk(wr_clk), .rd_clk(rd_clk), .wr_en(mem_wr_en),
        .rd_en(mem_rd_en), .wr_addr(mem_wr_addr), .rd_addr(mem_rd_addr),
        .wr_data(wr_data), .rd_data(rd_data) );
  writer u_writer ( .wr_clk(wr_clk), .wr_rst_n(wr_rst_n), .wr_en(wr_en),
        .rd_ptr_gray_sync(wr_ptr_gray_sync), .wr_ptr_gray(wr_ptr_gray),
        .wr_addr(mem_wr_addr), .full(full), .mem_wr_en(mem_wr_en) );
  reader u_reader ( .rd_clk(rd_clk), .rd_rst_n(rd_rst_n), .rd_en(rd_en),
        .wr_ptr_gray_sync(rd_ptr_gray_sync), .rd_ptr_gray(rd_ptr_gray),
        .rd_addr(mem_rd_addr), .empty(empty), .mem_rd_en(mem_rd_en) );
  sync_2ff u_sync_wr_to_rd ( .clk(rd_clk), .rst_n(rd_rst_n), .async_in(
        wr_ptr_gray), .sync_out(rd_ptr_gray_sync) );
  sync_2ff u_sync_rd_to_wr ( .clk(wr_clk), .rst_n(wr_rst_n), .async_in(
        rd_ptr_gray), .sync_out(wr_ptr_gray_sync) );
endmodule