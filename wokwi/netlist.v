/* Automatically generated from https://wokwi.com/projects/482817911042729985 */

`default_nettype none

// verilator lint_off UNUSEDSIGNAL
// verilator lint_off PINCONNECTEMPTY

module tt_um_wokwi_482817911042729985(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,    // Dedicated outputs
  input  wire [7:0] uio_in,    // IOs: Input path
  output wire [7:0] uio_out,    // IOs: Output path
  output wire [7:0] uio_oe,    // IOs: Enable path (active high: 0=input, 1=output)
  input ena,
  input clk,
  input rst_n
);
  wire net1 = ui_in[0];
  wire net2 = ui_in[1];
  wire net3 = ui_in[2];
  wire net4 = ui_in[3];
  wire net5 = ui_in[4];
  wire net6 = ui_in[5];
  wire net7 = ui_in[6];
  wire net8 = ui_in[7];
  wire net9;
  wire net10;
  wire net11;
  wire net12;
  wire net13;
  wire net14;
  wire net15;
  wire net16;
  wire net17 = 1'b0;
  wire net18 = 1'b1;
  wire net19 = 1'b1;
  wire net20 = 1'b0;
  wire net21 = 1'b1;
  wire net22;
  wire net23;
  wire net24;
  wire net25;
  wire net26;
  wire net27;
  wire net28;
  wire net29;
  wire net30;
  wire net31;
  wire net32;
  wire net33;
  wire net34;
  wire net35;
  wire net36;
  wire net37;
  wire net38;
  wire net39;
  wire net40;
  wire net41;
  wire net42;
  wire net43;
  wire net44;
  wire net45;
  wire net46;
  wire net47;
  wire net48;
  wire net49;
  wire net50;
  wire net51;
  wire net52;
  wire net53;
  wire net54;
  wire net55;
  wire net56;
  wire net57;
  wire net58;
  wire net59;
  wire net60;
  wire net61;
  wire net62;
  wire net63;
  wire net64;
  wire net65;
  wire net66;
  wire net67;
  wire net68;
  wire net69;
  wire net70;
  wire net71;
  wire net72;
  wire net73;
  wire net74;
  wire net75;
  wire net76;
  wire net77;
  wire net78;
  wire net79;

  assign uo_out[0] = net9;
  assign uo_out[1] = net10;
  assign uo_out[2] = net11;
  assign uo_out[3] = net12;
  assign uo_out[4] = net13;
  assign uo_out[5] = net14;
  assign uo_out[6] = net15;
  assign uo_out[7] = net16;
  assign uio_out[0] = 0;
  assign uio_oe[0] = 0;
  assign uio_out[1] = 0;
  assign uio_oe[1] = 0;
  assign uio_out[2] = 0;
  assign uio_oe[2] = 0;
  assign uio_out[3] = 0;
  assign uio_oe[3] = 0;
  assign uio_out[4] = 0;
  assign uio_oe[4] = 0;
  assign uio_out[5] = 0;
  assign uio_oe[5] = 0;
  assign uio_out[6] = 0;
  assign uio_oe[6] = 0;
  assign uio_out[7] = 0;
  assign uio_oe[7] = 0;

  not_cell op0_n (
    .in (net7),
    .out (net22)
  );
  not_cell op1_n (
    .in (net8),
    .out (net23)
  );
  xor_cell b_eff0 (
    .a (net4),
    .b (net7),
    .out (net24)
  );
  xor_cell prop0 (
    .a (net1),
    .b (net24),
    .out (net25)
  );
  and_cell gen0 (
    .a (net1),
    .b (net24),
    .out (net26)
  );
  xor_cell sum0 (
    .a (net25),
    .b (net7),
    .out (net27)
  );
  and_cell carry_prop0 (
    .a (net25),
    .b (net7),
    .out (net28)
  );
  or_cell carry0 (
    .a (net26),
    .b (net28),
    .out (net29)
  );
  not_cell prop_n0 (
    .in (net25),
    .out (net30)
  );
  and_cell logic_and0 (
    .a (net26),
    .b (net22),
    .out (net31)
  );
  and_cell logic_xor0 (
    .a (net30),
    .b (net7),
    .out (net32)
  );
  or_cell logic0 (
    .a (net31),
    .b (net32),
    .out (net33)
  );
  and_cell arith_sel0 (
    .a (net27),
    .b (net23),
    .out (net34)
  );
  and_cell logic_sel0 (
    .a (net33),
    .b (net8),
    .out (net35)
  );
  or_cell result0 (
    .a (net34),
    .b (net35),
    .out (net36)
  );
  xor_cell b_eff1 (
    .a (net5),
    .b (net7),
    .out (net37)
  );
  xor_cell prop1 (
    .a (net2),
    .b (net37),
    .out (net38)
  );
  and_cell gen1 (
    .a (net2),
    .b (net37),
    .out (net39)
  );
  xor_cell sum1 (
    .a (net38),
    .b (net29),
    .out (net40)
  );
  and_cell carry_prop1 (
    .a (net38),
    .b (net29),
    .out (net41)
  );
  or_cell carry1 (
    .a (net39),
    .b (net41),
    .out (net42)
  );
  not_cell prop_n1 (
    .in (net38),
    .out (net43)
  );
  and_cell logic_and1 (
    .a (net39),
    .b (net22),
    .out (net44)
  );
  and_cell logic_xor1 (
    .a (net43),
    .b (net7),
    .out (net45)
  );
  or_cell logic1 (
    .a (net44),
    .b (net45),
    .out (net46)
  );
  and_cell arith_sel1 (
    .a (net40),
    .b (net23),
    .out (net47)
  );
  and_cell logic_sel1 (
    .a (net46),
    .b (net8),
    .out (net48)
  );
  or_cell result1 (
    .a (net47),
    .b (net48),
    .out (net49)
  );
  xor_cell b_eff2 (
    .a (net6),
    .b (net7),
    .out (net50)
  );
  xor_cell prop2 (
    .a (net3),
    .b (net50),
    .out (net51)
  );
  and_cell gen2 (
    .a (net3),
    .b (net50),
    .out (net52)
  );
  xor_cell sum2 (
    .a (net51),
    .b (net42),
    .out (net53)
  );
  and_cell carry_prop2 (
    .a (net51),
    .b (net42),
    .out (net54)
  );
  or_cell carry2 (
    .a (net52),
    .b (net54),
    .out (net55)
  );
  not_cell prop_n2 (
    .in (net51),
    .out (net56)
  );
  and_cell logic_and2 (
    .a (net52),
    .b (net22),
    .out (net57)
  );
  and_cell logic_xor2 (
    .a (net56),
    .b (net7),
    .out (net58)
  );
  or_cell logic2 (
    .a (net57),
    .b (net58),
    .out (net59)
  );
  and_cell arith_sel2 (
    .a (net53),
    .b (net23),
    .out (net60)
  );
  and_cell logic_sel2 (
    .a (net59),
    .b (net8),
    .out (net61)
  );
  or_cell result2 (
    .a (net60),
    .b (net61),
    .out (net62)
  );
  xor_cell carry_or_borrow (
    .a (net55),
    .b (net7),
    .out (net63)
  );
  and_cell flag (
    .a (net63),
    .b (net23),
    .out (net16)
  );
  not_cell r0_n (
    .in (net36),
    .out (net64)
  );
  not_cell r1_n (
    .in (net49),
    .out (net65)
  );
  not_cell r2_n (
    .in (net62),
    .out (net66)
  );
  xor_cell neq20 (
    .a (net62),
    .b (net36),
    .out (net67)
  );
  not_cell eq20 (
    .in (net67),
    .out (net68)
  );
  or_cell seg_a (
    .a (net49),
    .b (net68),
    .out (net9)
  );
  xor_cell neq10 (
    .a (net49),
    .b (net36),
    .out (net69)
  );
  not_cell eq10 (
    .in (net69),
    .out (net70)
  );
  or_cell seg_b (
    .a (net66),
    .b (net70),
    .out (net10)
  );
  or_cell c_part (
    .a (net62),
    .b (net65),
    .out (net71)
  );
  or_cell seg_c (
    .a (net71),
    .b (net36),
    .out (net11)
  );
  and_cell r1_r0 (
    .a (net49),
    .b (net36),
    .out (net72)
  );
  and_cell is_seven (
    .a (net62),
    .b (net72),
    .out (net73)
  );
  not_cell not_seven (
    .in (net73),
    .out (net74)
  );
  and_cell seg_d (
    .a (net9),
    .b (net74),
    .out (net12)
  );
  or_cell e_part (
    .a (net66),
    .b (net49),
    .out (net75)
  );
  and_cell seg_e (
    .a (net64),
    .b (net75),
    .out (net13)
  );
  and_cell f0 (
    .a (net65),
    .b (net64),
    .out (net76)
  );
  not_cell not_r1_r0 (
    .in (net72),
    .out (net77)
  );
  and_cell f1 (
    .a (net62),
    .b (net77),
    .out (net78)
  );
  or_cell seg_f (
    .a (net76),
    .b (net78),
    .out (net14)
  );
  or_cell g_part (
    .a (net62),
    .b (net49),
    .out (net79)
  );
  and_cell seg_g (
    .a (net79),
    .b (net74),
    .out (net15)
  );
endmodule
