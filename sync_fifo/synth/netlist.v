module fifo ( clk, reset, write_en, read_en, data_in, data_out, full, empty );
  input [7:0] data_in;
  output [7:0] data_out;
  input clk, reset, write_en, read_en;
  output full, empty;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29,
         N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43,
         N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57,
         N58, N59, N60, N61, N62, \memory[0][7] , \memory[0][6] ,
         \memory[0][5] , \memory[0][4] , \memory[0][3] , \memory[0][2] ,
         \memory[0][1] , \memory[0][0] , \memory[1][7] , \memory[1][6] ,
         \memory[1][5] , \memory[1][4] , \memory[1][3] , \memory[1][2] ,
         \memory[1][1] , \memory[1][0] , \memory[2][7] , \memory[2][6] ,
         \memory[2][5] , \memory[2][4] , \memory[2][3] , \memory[2][2] ,
         \memory[2][1] , \memory[2][0] , \memory[3][7] , \memory[3][6] ,
         \memory[3][5] , \memory[3][4] , \memory[3][3] , \memory[3][2] ,
         \memory[3][1] , \memory[3][0] , \memory[4][7] , \memory[4][6] ,
         \memory[4][5] , \memory[4][4] , \memory[4][3] , \memory[4][2] ,
         \memory[4][1] , \memory[4][0] , \memory[5][7] , \memory[5][6] ,
         \memory[5][5] , \memory[5][4] , \memory[5][3] , \memory[5][2] ,
         \memory[5][1] , \memory[5][0] , \memory[6][7] , \memory[6][6] ,
         \memory[6][5] , \memory[6][4] , \memory[6][3] , \memory[6][2] ,
         \memory[6][1] , \memory[6][0] , \memory[7][7] , \memory[7][6] ,
         \memory[7][5] , \memory[7][4] , \memory[7][3] , \memory[7][2] ,
         \memory[7][1] , \memory[7][0] , \memory[8][7] , \memory[8][6] ,
         \memory[8][5] , \memory[8][4] , \memory[8][3] , \memory[8][2] ,
         \memory[8][1] , \memory[8][0] , \memory[9][7] , \memory[9][6] ,
         \memory[9][5] , \memory[9][4] , \memory[9][3] , \memory[9][2] ,
         \memory[9][1] , \memory[9][0] , \memory[10][7] , \memory[10][6] ,
         \memory[10][5] , \memory[10][4] , \memory[10][3] , \memory[10][2] ,
         \memory[10][1] , \memory[10][0] , \memory[11][7] , \memory[11][6] ,
         \memory[11][5] , \memory[11][4] , \memory[11][3] , \memory[11][2] ,
         \memory[11][1] , \memory[11][0] , \memory[12][7] , \memory[12][6] ,
         \memory[12][5] , \memory[12][4] , \memory[12][3] , \memory[12][2] ,
         \memory[12][1] , \memory[12][0] , \memory[13][7] , \memory[13][6] ,
         \memory[13][5] , \memory[13][4] , \memory[13][3] , \memory[13][2] ,
         \memory[13][1] , \memory[13][0] , \memory[14][7] , \memory[14][6] ,
         \memory[14][5] , \memory[14][4] , \memory[14][3] , \memory[14][2] ,
         \memory[14][1] , \memory[14][0] , \memory[15][7] , \memory[15][6] ,
         \memory[15][5] , \memory[15][4] , \memory[15][3] , \memory[15][2] ,
         \memory[15][1] , \memory[15][0] , N63, N64, N65, N66, N67, N68, N69,
         N70, N71, N72, N73, N74, N75, N76, N77, N78, N79, N80, N81, N82, N83,
         N84, N85, N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97;
  wire   [4:0] wr_ptr;
  wire   [4:0] rd_ptr;

  EQ_UNS_OP eq_26 ( .A(wr_ptr[3:0]), .B(rd_ptr[3:0]), .Z(N14) );
  GTECH_XOR2 C4 ( .A(wr_ptr[4]), .B(rd_ptr[4]), .Z(N15) );
  EQ_UNS_OP eq_29 ( .A(wr_ptr), .B(rd_ptr), .Z(empty) );
  \**SEQGEN**  \rd_ptr_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(N28),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(rd_ptr[4]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N17) );
  \**SEQGEN**  \rd_ptr_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(N27),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(rd_ptr[3]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N17) );
  \**SEQGEN**  \rd_ptr_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N26),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(rd_ptr[2]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N17) );
  \**SEQGEN**  \rd_ptr_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N25),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(rd_ptr[1]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N17) );
  \**SEQGEN**  \rd_ptr_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N24),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(rd_ptr[0]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N17) );
  \**SEQGEN**  \wr_ptr_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(N43),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(wr_ptr[4]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N32) );
  \**SEQGEN**  \wr_ptr_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(N42),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(wr_ptr[3]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N32) );
  \**SEQGEN**  \wr_ptr_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N41),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(wr_ptr[2]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N32) );
  \**SEQGEN**  \wr_ptr_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N40),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(wr_ptr[1]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N32) );
  \**SEQGEN**  \wr_ptr_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N39),
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(wr_ptr[0]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N32) );
  \**SEQGEN**  \memory_reg[0][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[0][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[0][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N78) );
  \**SEQGEN**  \memory_reg[1][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[1][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[1][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N77) );
  \**SEQGEN**  \memory_reg[2][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[2][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[2][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N76) );
  \**SEQGEN**  \memory_reg[3][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[3][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[3][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N75) );
  \**SEQGEN**  \memory_reg[4][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[4][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[4][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N74) );
  \**SEQGEN**  \memory_reg[5][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[5][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[5][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N73) );
  \**SEQGEN**  \memory_reg[6][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[6][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[6][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N72) );
  \**SEQGEN**  \memory_reg[7][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[7][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[7][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N71) );
  \**SEQGEN**  \memory_reg[8][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[8][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[8][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N70) );
  \**SEQGEN**  \memory_reg[9][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[9][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[9][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N69) );
  \**SEQGEN**  \memory_reg[10][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[10][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[10][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N68) );
  \**SEQGEN**  \memory_reg[11][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[11][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[11][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N67) );
  \**SEQGEN**  \memory_reg[12][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[12][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[12][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N66) );
  \**SEQGEN**  \memory_reg[13][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[13][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[13][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N65) );
  \**SEQGEN**  \memory_reg[14][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[14][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[14][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N64) );
  \**SEQGEN**  \memory_reg[15][7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][7] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][6] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][5] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][4] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][3] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][2] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][1] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \memory_reg[15][0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        data_in[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        \memory[15][0] ), .synch_clear(1'b0), .synch_preset(1'b0),
        .synch_toggle(1'b0), .synch_enable(N63) );
  \**SEQGEN**  \data_out_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N80), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[7]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N81), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[6]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N82), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[5]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N83), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[4]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N84), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[3]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N85), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[2]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N86), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[1]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  \**SEQGEN**  \data_out_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N87), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(data_out[0]),
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0),
        .synch_enable(N79) );
  ADD_UNS_OP add_37 ( .A(rd_ptr), .B(1'b1), .Z({N23, N22, N21, N20, N19}) );
  ADD_UNS_OP add_46 ( .A(wr_ptr), .B(1'b1), .Z({N38, N37, N36, N35, N34}) );
  GTECH_AND2 C359 ( .A(wr_ptr[2]), .B(wr_ptr[3]), .Z(N88) );
  GTECH_AND2 C360 ( .A(N0), .B(wr_ptr[3]), .Z(N89) );
  GTECH_NOT I_0 ( .A(wr_ptr[2]), .Z(N0) );
  GTECH_AND2 C361 ( .A(wr_ptr[2]), .B(N1), .Z(N90) );
  GTECH_NOT I_1 ( .A(wr_ptr[3]), .Z(N1) );
  GTECH_AND2 C362 ( .A(N2), .B(N3), .Z(N91) );
  GTECH_NOT I_2 ( .A(wr_ptr[2]), .Z(N2) );
  GTECH_NOT I_3 ( .A(wr_ptr[3]), .Z(N3) );
  GTECH_AND2 C363 ( .A(wr_ptr[0]), .B(wr_ptr[1]), .Z(N92) );
  GTECH_AND2 C364 ( .A(N4), .B(wr_ptr[1]), .Z(N93) );
  GTECH_NOT I_4 ( .A(wr_ptr[0]), .Z(N4) );
  GTECH_AND2 C365 ( .A(wr_ptr[0]), .B(N5), .Z(N94) );
  GTECH_NOT I_5 ( .A(wr_ptr[1]), .Z(N5) );
  GTECH_AND2 C366 ( .A(N6), .B(N7), .Z(N95) );
  GTECH_NOT I_6 ( .A(wr_ptr[0]), .Z(N6) );
  GTECH_NOT I_7 ( .A(wr_ptr[1]), .Z(N7) );
  GTECH_AND2 C367 ( .A(N88), .B(N92), .Z(N62) );
  GTECH_AND2 C368 ( .A(N88), .B(N93), .Z(N61) );
  GTECH_AND2 C369 ( .A(N88), .B(N94), .Z(N60) );
  GTECH_AND2 C370 ( .A(N88), .B(N95), .Z(N59) );
  GTECH_AND2 C371 ( .A(N89), .B(N92), .Z(N58) );
  GTECH_AND2 C372 ( .A(N89), .B(N93), .Z(N57) );
  GTECH_AND2 C373 ( .A(N89), .B(N94), .Z(N56) );
  GTECH_AND2 C374 ( .A(N89), .B(N95), .Z(N55) );
  GTECH_AND2 C375 ( .A(N90), .B(N92), .Z(N54) );
  GTECH_AND2 C376 ( .A(N90), .B(N93), .Z(N53) );
  GTECH_AND2 C377 ( .A(N90), .B(N94), .Z(N52) );
  GTECH_AND2 C378 ( .A(N90), .B(N95), .Z(N51) );
  GTECH_AND2 C379 ( .A(N91), .B(N92), .Z(N50) );
  GTECH_AND2 C380 ( .A(N91), .B(N93), .Z(N49) );
  GTECH_AND2 C381 ( .A(N91), .B(N94), .Z(N48) );
  GTECH_AND2 C382 ( .A(N91), .B(N95), .Z(N47) );
  SELECT_OP C383 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N23, N22,
        N21, N20, N19}), .CONTROL1(N8), .CONTROL2(N30), .Z({N28, N27, N26, N25,
        N24}) );
  GTECH_BUF B_0 ( .A(reset), .Z(N8) );
  SELECT_OP C384 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N38, N37,
        N36, N35, N34}), .CONTROL1(N8), .CONTROL2(N44), .Z({N43, N42, N41, N40,
        N39}) );
  SELECT_OP C385 ( .DATA1({N47, N48, N49, N50, N51, N52, N53, N54, N55, N56,
        N57, N58, N59, N60, N61, N62}), .DATA2({1'b0, 1'b0, 1'b0, 1'b0, 1'b0,
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}),
        .CONTROL1(N9), .CONTROL2(N46), .Z({N78, N77, N76, N75, N74, N73, N72,
        N71, N70, N69, N68, N67, N66, N65, N64, N63}) );
  GTECH_BUF B_1 ( .A(N45), .Z(N9) );
  MUX_OP C386 ( .D0({\memory[0][0] , \memory[0][1] , \memory[0][2] ,
        \memory[0][3] , \memory[0][4] , \memory[0][5] , \memory[0][6] ,
        \memory[0][7] }), .D1({\memory[1][0] , \memory[1][1] , \memory[1][2] ,
        \memory[1][3] , \memory[1][4] , \memory[1][5] , \memory[1][6] ,
        \memory[1][7] }), .D2({\memory[2][0] , \memory[2][1] , \memory[2][2] ,
        \memory[2][3] , \memory[2][4] , \memory[2][5] , \memory[2][6] ,
        \memory[2][7] }), .D3({\memory[3][0] , \memory[3][1] , \memory[3][2] ,
        \memory[3][3] , \memory[3][4] , \memory[3][5] , \memory[3][6] ,
        \memory[3][7] }), .D4({\memory[4][0] , \memory[4][1] , \memory[4][2] ,
        \memory[4][3] , \memory[4][4] , \memory[4][5] , \memory[4][6] ,
        \memory[4][7] }), .D5({\memory[5][0] , \memory[5][1] , \memory[5][2] ,
        \memory[5][3] , \memory[5][4] , \memory[5][5] , \memory[5][6] ,
        \memory[5][7] }), .D6({\memory[6][0] , \memory[6][1] , \memory[6][2] ,
        \memory[6][3] , \memory[6][4] , \memory[6][5] , \memory[6][6] ,
        \memory[6][7] }), .D7({\memory[7][0] , \memory[7][1] , \memory[7][2] ,
        \memory[7][3] , \memory[7][4] , \memory[7][5] , \memory[7][6] ,
        \memory[7][7] }), .D8({\memory[8][0] , \memory[8][1] , \memory[8][2] ,
        \memory[8][3] , \memory[8][4] , \memory[8][5] , \memory[8][6] ,
        \memory[8][7] }), .D9({\memory[9][0] , \memory[9][1] , \memory[9][2] ,
        \memory[9][3] , \memory[9][4] , \memory[9][5] , \memory[9][6] ,
        \memory[9][7] }), .D10({\memory[10][0] , \memory[10][1] ,
        \memory[10][2] , \memory[10][3] , \memory[10][4] , \memory[10][5] ,
        \memory[10][6] , \memory[10][7] }), .D11({\memory[11][0] ,
        \memory[11][1] , \memory[11][2] , \memory[11][3] , \memory[11][4] ,
        \memory[11][5] , \memory[11][6] , \memory[11][7] }), .D12({
        \memory[12][0] , \memory[12][1] , \memory[12][2] , \memory[12][3] ,
        \memory[12][4] , \memory[12][5] , \memory[12][6] , \memory[12][7] }),
        .D13({\memory[13][0] , \memory[13][1] , \memory[13][2] ,
        \memory[13][3] , \memory[13][4] , \memory[13][5] , \memory[13][6] ,
        \memory[13][7] }), .D14({\memory[14][0] , \memory[14][1] ,
        \memory[14][2] , \memory[14][3] , \memory[14][4] , \memory[14][5] ,
        \memory[14][6] , \memory[14][7] }), .D15({\memory[15][0] ,
        \memory[15][1] , \memory[15][2] , \memory[15][3] , \memory[15][4] ,
        \memory[15][5] , \memory[15][6] , \memory[15][7] }), .S0(N10), .S1(N11), .S2(N12), .S3(N13), .Z({N87, N86, N85, N84, N83, N82, N81, N80}) );
  GTECH_BUF B_2 ( .A(rd_ptr[0]), .Z(N10) );
  GTECH_BUF B_3 ( .A(rd_ptr[1]), .Z(N11) );
  GTECH_BUF B_4 ( .A(rd_ptr[2]), .Z(N12) );
  GTECH_BUF B_5 ( .A(rd_ptr[3]), .Z(N13) );
  GTECH_AND2 C389 ( .A(N14), .B(N15), .Z(full) );
  GTECH_AND2 C390 ( .A(read_en), .B(N96), .Z(N16) );
  GTECH_NOT I_8 ( .A(empty), .Z(N96) );
  GTECH_OR2 C394 ( .A(N16), .B(reset), .Z(N17) );
  GTECH_BUF B_6 ( .A(N30), .Z(N18) );
  GTECH_NOT I_9 ( .A(reset), .Z(N29) );
  GTECH_AND2 C398 ( .A(N16), .B(N29), .Z(N30) );
  GTECH_AND2 C399 ( .A(N18), .B(N29) );
  GTECH_AND2 C400 ( .A(write_en), .B(N97), .Z(N31) );
  GTECH_NOT I_10 ( .A(full), .Z(N97) );
  GTECH_OR2 C403 ( .A(N31), .B(reset), .Z(N32) );
  GTECH_BUF B_7 ( .A(N44), .Z(N33) );
  GTECH_AND2 C406 ( .A(N31), .B(N29), .Z(N44) );
  GTECH_AND2 C407 ( .A(N33), .B(N29) );
  GTECH_AND2 C408 ( .A(write_en), .B(N97), .Z(N45) );
  GTECH_NOT I_11 ( .A(N45), .Z(N46) );
  GTECH_AND2 C412 ( .A(read_en), .B(N96), .Z(N79) );
endmodule