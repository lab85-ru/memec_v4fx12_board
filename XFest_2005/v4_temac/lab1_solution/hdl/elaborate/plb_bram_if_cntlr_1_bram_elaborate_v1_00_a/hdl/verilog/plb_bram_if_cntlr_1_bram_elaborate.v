//-----------------------------------------------------------------------------
// plb_bram_if_cntlr_1_bram_elaborate.v
//-----------------------------------------------------------------------------

module plb_bram_if_cntlr_1_bram_elaborate
  (
    BRAM_Rst_A,
    BRAM_Clk_A,
    BRAM_EN_A,
    BRAM_WEN_A,
    BRAM_Addr_A,
    BRAM_Din_A,
    BRAM_Dout_A,
    BRAM_Rst_B,
    BRAM_Clk_B,
    BRAM_EN_B,
    BRAM_WEN_B,
    BRAM_Addr_B,
    BRAM_Din_B,
    BRAM_Dout_B
  );
  parameter
    C_MEMSIZE = 32768,
    C_PORT_DWIDTH = 64,
    C_PORT_AWIDTH = 32,
    C_NUM_WE = 8,
    C_FAMILY = "virtex4";
  input BRAM_Rst_A;
  input BRAM_Clk_A;
  input BRAM_EN_A;
  input [0:C_NUM_WE-1] BRAM_WEN_A;
  input [0:C_PORT_AWIDTH-1] BRAM_Addr_A;
  output [0:C_PORT_DWIDTH-1] BRAM_Din_A;
  input [0:C_PORT_DWIDTH-1] BRAM_Dout_A;
  input BRAM_Rst_B;
  input BRAM_Clk_B;
  input BRAM_EN_B;
  input [0:C_NUM_WE-1] BRAM_WEN_B;
  input [0:C_PORT_AWIDTH-1] BRAM_Addr_B;
  output [0:C_PORT_DWIDTH-1] BRAM_Din_B;
  input [0:C_PORT_DWIDTH-1] BRAM_Dout_B;

  // Internal signals

  wire net_gnd0;
  wire [3:0] net_gnd4;
  wire net_vcc0;
  wire [14:0] pgassign1;
  wire [31:0] pgassign10;
  wire [3:0] pgassign100;
  wire [14:0] pgassign101;
  wire [31:0] pgassign102;
  wire [31:0] pgassign103;
  wire [3:0] pgassign104;
  wire [14:0] pgassign105;
  wire [31:0] pgassign106;
  wire [31:0] pgassign107;
  wire [3:0] pgassign108;
  wire [14:0] pgassign109;
  wire [31:0] pgassign11;
  wire [31:0] pgassign110;
  wire [31:0] pgassign111;
  wire [3:0] pgassign112;
  wire [14:0] pgassign113;
  wire [31:0] pgassign114;
  wire [31:0] pgassign115;
  wire [3:0] pgassign116;
  wire [14:0] pgassign117;
  wire [31:0] pgassign118;
  wire [31:0] pgassign119;
  wire [3:0] pgassign12;
  wire [3:0] pgassign120;
  wire [14:0] pgassign121;
  wire [31:0] pgassign122;
  wire [31:0] pgassign123;
  wire [3:0] pgassign124;
  wire [14:0] pgassign125;
  wire [31:0] pgassign126;
  wire [31:0] pgassign127;
  wire [3:0] pgassign128;
  wire [0:0] pgassign129;
  wire [14:0] pgassign13;
  wire [1:0] pgassign130;
  wire [27:0] pgassign131;
  wire [31:0] pgassign14;
  wire [31:0] pgassign15;
  wire [3:0] pgassign16;
  wire [14:0] pgassign17;
  wire [31:0] pgassign18;
  wire [31:0] pgassign19;
  wire [31:0] pgassign2;
  wire [3:0] pgassign20;
  wire [14:0] pgassign21;
  wire [31:0] pgassign22;
  wire [31:0] pgassign23;
  wire [3:0] pgassign24;
  wire [14:0] pgassign25;
  wire [31:0] pgassign26;
  wire [31:0] pgassign27;
  wire [3:0] pgassign28;
  wire [14:0] pgassign29;
  wire [31:0] pgassign3;
  wire [31:0] pgassign30;
  wire [31:0] pgassign31;
  wire [3:0] pgassign32;
  wire [14:0] pgassign33;
  wire [31:0] pgassign34;
  wire [31:0] pgassign35;
  wire [3:0] pgassign36;
  wire [14:0] pgassign37;
  wire [31:0] pgassign38;
  wire [31:0] pgassign39;
  wire [3:0] pgassign4;
  wire [3:0] pgassign40;
  wire [14:0] pgassign41;
  wire [31:0] pgassign42;
  wire [31:0] pgassign43;
  wire [3:0] pgassign44;
  wire [14:0] pgassign45;
  wire [31:0] pgassign46;
  wire [31:0] pgassign47;
  wire [3:0] pgassign48;
  wire [14:0] pgassign49;
  wire [14:0] pgassign5;
  wire [31:0] pgassign50;
  wire [31:0] pgassign51;
  wire [3:0] pgassign52;
  wire [14:0] pgassign53;
  wire [31:0] pgassign54;
  wire [31:0] pgassign55;
  wire [3:0] pgassign56;
  wire [14:0] pgassign57;
  wire [31:0] pgassign58;
  wire [31:0] pgassign59;
  wire [31:0] pgassign6;
  wire [3:0] pgassign60;
  wire [14:0] pgassign61;
  wire [31:0] pgassign62;
  wire [31:0] pgassign63;
  wire [3:0] pgassign64;
  wire [14:0] pgassign65;
  wire [31:0] pgassign66;
  wire [31:0] pgassign67;
  wire [3:0] pgassign68;
  wire [14:0] pgassign69;
  wire [31:0] pgassign7;
  wire [31:0] pgassign70;
  wire [31:0] pgassign71;
  wire [3:0] pgassign72;
  wire [14:0] pgassign73;
  wire [31:0] pgassign74;
  wire [31:0] pgassign75;
  wire [3:0] pgassign76;
  wire [14:0] pgassign77;
  wire [31:0] pgassign78;
  wire [31:0] pgassign79;
  wire [3:0] pgassign8;
  wire [3:0] pgassign80;
  wire [14:0] pgassign81;
  wire [31:0] pgassign82;
  wire [31:0] pgassign83;
  wire [3:0] pgassign84;
  wire [14:0] pgassign85;
  wire [31:0] pgassign86;
  wire [31:0] pgassign87;
  wire [3:0] pgassign88;
  wire [14:0] pgassign89;
  wire [14:0] pgassign9;
  wire [31:0] pgassign90;
  wire [31:0] pgassign91;
  wire [3:0] pgassign92;
  wire [14:0] pgassign93;
  wire [31:0] pgassign94;
  wire [31:0] pgassign95;
  wire [3:0] pgassign96;
  wire [14:0] pgassign97;
  wire [31:0] pgassign98;
  wire [31:0] pgassign99;

  // Internal assignments

  assign pgassign129[0:0] = 1'b1;
  assign pgassign130[1:0] = 2'b00;
  assign pgassign131[27:0] = 28'b0000000000000000000000000000;
  assign pgassign1[14:14] = 1'b1;
  assign pgassign1[13:2] = BRAM_Addr_A[17:28];
  assign pgassign1[1:0] = 2'b00;
  assign pgassign2[31:4] = 28'b0000000000000000000000000000;
  assign pgassign2[3:0] = BRAM_Dout_A[0:3];
  assign BRAM_Din_A[0:3] = pgassign3[3:0];
  assign pgassign4[3:3] = BRAM_WEN_A[0:0];
  assign pgassign4[2:2] = BRAM_WEN_A[0:0];
  assign pgassign4[1:1] = BRAM_WEN_A[0:0];
  assign pgassign4[0:0] = BRAM_WEN_A[0:0];
  assign pgassign5[14:14] = 1'b1;
  assign pgassign5[13:2] = BRAM_Addr_B[17:28];
  assign pgassign5[1:0] = 2'b00;
  assign pgassign6[31:4] = 28'b0000000000000000000000000000;
  assign pgassign6[3:0] = BRAM_Dout_B[0:3];
  assign BRAM_Din_B[0:3] = pgassign7[3:0];
  assign pgassign8[3:3] = BRAM_WEN_B[0:0];
  assign pgassign8[2:2] = BRAM_WEN_B[0:0];
  assign pgassign8[1:1] = BRAM_WEN_B[0:0];
  assign pgassign8[0:0] = BRAM_WEN_B[0:0];
  assign pgassign9[14:14] = 1'b1;
  assign pgassign9[13:2] = BRAM_Addr_A[17:28];
  assign pgassign9[1:0] = 2'b00;
  assign pgassign10[31:4] = 28'b0000000000000000000000000000;
  assign pgassign10[3:0] = BRAM_Dout_A[4:7];
  assign BRAM_Din_A[4:7] = pgassign11[3:0];
  assign pgassign12[3:3] = BRAM_WEN_A[0:0];
  assign pgassign12[2:2] = BRAM_WEN_A[0:0];
  assign pgassign12[1:1] = BRAM_WEN_A[0:0];
  assign pgassign12[0:0] = BRAM_WEN_A[0:0];
  assign pgassign13[14:14] = 1'b1;
  assign pgassign13[13:2] = BRAM_Addr_B[17:28];
  assign pgassign13[1:0] = 2'b00;
  assign pgassign14[31:4] = 28'b0000000000000000000000000000;
  assign pgassign14[3:0] = BRAM_Dout_B[4:7];
  assign BRAM_Din_B[4:7] = pgassign15[3:0];
  assign pgassign16[3:3] = BRAM_WEN_B[0:0];
  assign pgassign16[2:2] = BRAM_WEN_B[0:0];
  assign pgassign16[1:1] = BRAM_WEN_B[0:0];
  assign pgassign16[0:0] = BRAM_WEN_B[0:0];
  assign pgassign17[14:14] = 1'b1;
  assign pgassign17[13:2] = BRAM_Addr_A[17:28];
  assign pgassign17[1:0] = 2'b00;
  assign pgassign18[31:4] = 28'b0000000000000000000000000000;
  assign pgassign18[3:0] = BRAM_Dout_A[8:11];
  assign BRAM_Din_A[8:11] = pgassign19[3:0];
  assign pgassign20[3:3] = BRAM_WEN_A[1:1];
  assign pgassign20[2:2] = BRAM_WEN_A[1:1];
  assign pgassign20[1:1] = BRAM_WEN_A[1:1];
  assign pgassign20[0:0] = BRAM_WEN_A[1:1];
  assign pgassign21[14:14] = 1'b1;
  assign pgassign21[13:2] = BRAM_Addr_B[17:28];
  assign pgassign21[1:0] = 2'b00;
  assign pgassign22[31:4] = 28'b0000000000000000000000000000;
  assign pgassign22[3:0] = BRAM_Dout_B[8:11];
  assign BRAM_Din_B[8:11] = pgassign23[3:0];
  assign pgassign24[3:3] = BRAM_WEN_B[1:1];
  assign pgassign24[2:2] = BRAM_WEN_B[1:1];
  assign pgassign24[1:1] = BRAM_WEN_B[1:1];
  assign pgassign24[0:0] = BRAM_WEN_B[1:1];
  assign pgassign25[14:14] = 1'b1;
  assign pgassign25[13:2] = BRAM_Addr_A[17:28];
  assign pgassign25[1:0] = 2'b00;
  assign pgassign26[31:4] = 28'b0000000000000000000000000000;
  assign pgassign26[3:0] = BRAM_Dout_A[12:15];
  assign BRAM_Din_A[12:15] = pgassign27[3:0];
  assign pgassign28[3:3] = BRAM_WEN_A[1:1];
  assign pgassign28[2:2] = BRAM_WEN_A[1:1];
  assign pgassign28[1:1] = BRAM_WEN_A[1:1];
  assign pgassign28[0:0] = BRAM_WEN_A[1:1];
  assign pgassign29[14:14] = 1'b1;
  assign pgassign29[13:2] = BRAM_Addr_B[17:28];
  assign pgassign29[1:0] = 2'b00;
  assign pgassign30[31:4] = 28'b0000000000000000000000000000;
  assign pgassign30[3:0] = BRAM_Dout_B[12:15];
  assign BRAM_Din_B[12:15] = pgassign31[3:0];
  assign pgassign32[3:3] = BRAM_WEN_B[1:1];
  assign pgassign32[2:2] = BRAM_WEN_B[1:1];
  assign pgassign32[1:1] = BRAM_WEN_B[1:1];
  assign pgassign32[0:0] = BRAM_WEN_B[1:1];
  assign pgassign33[14:14] = 1'b1;
  assign pgassign33[13:2] = BRAM_Addr_A[17:28];
  assign pgassign33[1:0] = 2'b00;
  assign pgassign34[31:4] = 28'b0000000000000000000000000000;
  assign pgassign34[3:0] = BRAM_Dout_A[16:19];
  assign BRAM_Din_A[16:19] = pgassign35[3:0];
  assign pgassign36[3:3] = BRAM_WEN_A[2:2];
  assign pgassign36[2:2] = BRAM_WEN_A[2:2];
  assign pgassign36[1:1] = BRAM_WEN_A[2:2];
  assign pgassign36[0:0] = BRAM_WEN_A[2:2];
  assign pgassign37[14:14] = 1'b1;
  assign pgassign37[13:2] = BRAM_Addr_B[17:28];
  assign pgassign37[1:0] = 2'b00;
  assign pgassign38[31:4] = 28'b0000000000000000000000000000;
  assign pgassign38[3:0] = BRAM_Dout_B[16:19];
  assign BRAM_Din_B[16:19] = pgassign39[3:0];
  assign pgassign40[3:3] = BRAM_WEN_B[2:2];
  assign pgassign40[2:2] = BRAM_WEN_B[2:2];
  assign pgassign40[1:1] = BRAM_WEN_B[2:2];
  assign pgassign40[0:0] = BRAM_WEN_B[2:2];
  assign pgassign41[14:14] = 1'b1;
  assign pgassign41[13:2] = BRAM_Addr_A[17:28];
  assign pgassign41[1:0] = 2'b00;
  assign pgassign42[31:4] = 28'b0000000000000000000000000000;
  assign pgassign42[3:0] = BRAM_Dout_A[20:23];
  assign BRAM_Din_A[20:23] = pgassign43[3:0];
  assign pgassign44[3:3] = BRAM_WEN_A[2:2];
  assign pgassign44[2:2] = BRAM_WEN_A[2:2];
  assign pgassign44[1:1] = BRAM_WEN_A[2:2];
  assign pgassign44[0:0] = BRAM_WEN_A[2:2];
  assign pgassign45[14:14] = 1'b1;
  assign pgassign45[13:2] = BRAM_Addr_B[17:28];
  assign pgassign45[1:0] = 2'b00;
  assign pgassign46[31:4] = 28'b0000000000000000000000000000;
  assign pgassign46[3:0] = BRAM_Dout_B[20:23];
  assign BRAM_Din_B[20:23] = pgassign47[3:0];
  assign pgassign48[3:3] = BRAM_WEN_B[2:2];
  assign pgassign48[2:2] = BRAM_WEN_B[2:2];
  assign pgassign48[1:1] = BRAM_WEN_B[2:2];
  assign pgassign48[0:0] = BRAM_WEN_B[2:2];
  assign pgassign49[14:14] = 1'b1;
  assign pgassign49[13:2] = BRAM_Addr_A[17:28];
  assign pgassign49[1:0] = 2'b00;
  assign pgassign50[31:4] = 28'b0000000000000000000000000000;
  assign pgassign50[3:0] = BRAM_Dout_A[24:27];
  assign BRAM_Din_A[24:27] = pgassign51[3:0];
  assign pgassign52[3:3] = BRAM_WEN_A[3:3];
  assign pgassign52[2:2] = BRAM_WEN_A[3:3];
  assign pgassign52[1:1] = BRAM_WEN_A[3:3];
  assign pgassign52[0:0] = BRAM_WEN_A[3:3];
  assign pgassign53[14:14] = 1'b1;
  assign pgassign53[13:2] = BRAM_Addr_B[17:28];
  assign pgassign53[1:0] = 2'b00;
  assign pgassign54[31:4] = 28'b0000000000000000000000000000;
  assign pgassign54[3:0] = BRAM_Dout_B[24:27];
  assign BRAM_Din_B[24:27] = pgassign55[3:0];
  assign pgassign56[3:3] = BRAM_WEN_B[3:3];
  assign pgassign56[2:2] = BRAM_WEN_B[3:3];
  assign pgassign56[1:1] = BRAM_WEN_B[3:3];
  assign pgassign56[0:0] = BRAM_WEN_B[3:3];
  assign pgassign57[14:14] = 1'b1;
  assign pgassign57[13:2] = BRAM_Addr_A[17:28];
  assign pgassign57[1:0] = 2'b00;
  assign pgassign58[31:4] = 28'b0000000000000000000000000000;
  assign pgassign58[3:0] = BRAM_Dout_A[28:31];
  assign BRAM_Din_A[28:31] = pgassign59[3:0];
  assign pgassign60[3:3] = BRAM_WEN_A[3:3];
  assign pgassign60[2:2] = BRAM_WEN_A[3:3];
  assign pgassign60[1:1] = BRAM_WEN_A[3:3];
  assign pgassign60[0:0] = BRAM_WEN_A[3:3];
  assign pgassign61[14:14] = 1'b1;
  assign pgassign61[13:2] = BRAM_Addr_B[17:28];
  assign pgassign61[1:0] = 2'b00;
  assign pgassign62[31:4] = 28'b0000000000000000000000000000;
  assign pgassign62[3:0] = BRAM_Dout_B[28:31];
  assign BRAM_Din_B[28:31] = pgassign63[3:0];
  assign pgassign64[3:3] = BRAM_WEN_B[3:3];
  assign pgassign64[2:2] = BRAM_WEN_B[3:3];
  assign pgassign64[1:1] = BRAM_WEN_B[3:3];
  assign pgassign64[0:0] = BRAM_WEN_B[3:3];
  assign pgassign65[14:14] = 1'b1;
  assign pgassign65[13:2] = BRAM_Addr_A[17:28];
  assign pgassign65[1:0] = 2'b00;
  assign pgassign66[31:4] = 28'b0000000000000000000000000000;
  assign pgassign66[3:0] = BRAM_Dout_A[32:35];
  assign BRAM_Din_A[32:35] = pgassign67[3:0];
  assign pgassign68[3:3] = BRAM_WEN_A[4:4];
  assign pgassign68[2:2] = BRAM_WEN_A[4:4];
  assign pgassign68[1:1] = BRAM_WEN_A[4:4];
  assign pgassign68[0:0] = BRAM_WEN_A[4:4];
  assign pgassign69[14:14] = 1'b1;
  assign pgassign69[13:2] = BRAM_Addr_B[17:28];
  assign pgassign69[1:0] = 2'b00;
  assign pgassign70[31:4] = 28'b0000000000000000000000000000;
  assign pgassign70[3:0] = BRAM_Dout_B[32:35];
  assign BRAM_Din_B[32:35] = pgassign71[3:0];
  assign pgassign72[3:3] = BRAM_WEN_B[4:4];
  assign pgassign72[2:2] = BRAM_WEN_B[4:4];
  assign pgassign72[1:1] = BRAM_WEN_B[4:4];
  assign pgassign72[0:0] = BRAM_WEN_B[4:4];
  assign pgassign73[14:14] = 1'b1;
  assign pgassign73[13:2] = BRAM_Addr_A[17:28];
  assign pgassign73[1:0] = 2'b00;
  assign pgassign74[31:4] = 28'b0000000000000000000000000000;
  assign pgassign74[3:0] = BRAM_Dout_A[36:39];
  assign BRAM_Din_A[36:39] = pgassign75[3:0];
  assign pgassign76[3:3] = BRAM_WEN_A[4:4];
  assign pgassign76[2:2] = BRAM_WEN_A[4:4];
  assign pgassign76[1:1] = BRAM_WEN_A[4:4];
  assign pgassign76[0:0] = BRAM_WEN_A[4:4];
  assign pgassign77[14:14] = 1'b1;
  assign pgassign77[13:2] = BRAM_Addr_B[17:28];
  assign pgassign77[1:0] = 2'b00;
  assign pgassign78[31:4] = 28'b0000000000000000000000000000;
  assign pgassign78[3:0] = BRAM_Dout_B[36:39];
  assign BRAM_Din_B[36:39] = pgassign79[3:0];
  assign pgassign80[3:3] = BRAM_WEN_B[4:4];
  assign pgassign80[2:2] = BRAM_WEN_B[4:4];
  assign pgassign80[1:1] = BRAM_WEN_B[4:4];
  assign pgassign80[0:0] = BRAM_WEN_B[4:4];
  assign pgassign81[14:14] = 1'b1;
  assign pgassign81[13:2] = BRAM_Addr_A[17:28];
  assign pgassign81[1:0] = 2'b00;
  assign pgassign82[31:4] = 28'b0000000000000000000000000000;
  assign pgassign82[3:0] = BRAM_Dout_A[40:43];
  assign BRAM_Din_A[40:43] = pgassign83[3:0];
  assign pgassign84[3:3] = BRAM_WEN_A[5:5];
  assign pgassign84[2:2] = BRAM_WEN_A[5:5];
  assign pgassign84[1:1] = BRAM_WEN_A[5:5];
  assign pgassign84[0:0] = BRAM_WEN_A[5:5];
  assign pgassign85[14:14] = 1'b1;
  assign pgassign85[13:2] = BRAM_Addr_B[17:28];
  assign pgassign85[1:0] = 2'b00;
  assign pgassign86[31:4] = 28'b0000000000000000000000000000;
  assign pgassign86[3:0] = BRAM_Dout_B[40:43];
  assign BRAM_Din_B[40:43] = pgassign87[3:0];
  assign pgassign88[3:3] = BRAM_WEN_B[5:5];
  assign pgassign88[2:2] = BRAM_WEN_B[5:5];
  assign pgassign88[1:1] = BRAM_WEN_B[5:5];
  assign pgassign88[0:0] = BRAM_WEN_B[5:5];
  assign pgassign89[14:14] = 1'b1;
  assign pgassign89[13:2] = BRAM_Addr_A[17:28];
  assign pgassign89[1:0] = 2'b00;
  assign pgassign90[31:4] = 28'b0000000000000000000000000000;
  assign pgassign90[3:0] = BRAM_Dout_A[44:47];
  assign BRAM_Din_A[44:47] = pgassign91[3:0];
  assign pgassign92[3:3] = BRAM_WEN_A[5:5];
  assign pgassign92[2:2] = BRAM_WEN_A[5:5];
  assign pgassign92[1:1] = BRAM_WEN_A[5:5];
  assign pgassign92[0:0] = BRAM_WEN_A[5:5];
  assign pgassign93[14:14] = 1'b1;
  assign pgassign93[13:2] = BRAM_Addr_B[17:28];
  assign pgassign93[1:0] = 2'b00;
  assign pgassign94[31:4] = 28'b0000000000000000000000000000;
  assign pgassign94[3:0] = BRAM_Dout_B[44:47];
  assign BRAM_Din_B[44:47] = pgassign95[3:0];
  assign pgassign96[3:3] = BRAM_WEN_B[5:5];
  assign pgassign96[2:2] = BRAM_WEN_B[5:5];
  assign pgassign96[1:1] = BRAM_WEN_B[5:5];
  assign pgassign96[0:0] = BRAM_WEN_B[5:5];
  assign pgassign97[14:14] = 1'b1;
  assign pgassign97[13:2] = BRAM_Addr_A[17:28];
  assign pgassign97[1:0] = 2'b00;
  assign pgassign98[31:4] = 28'b0000000000000000000000000000;
  assign pgassign98[3:0] = BRAM_Dout_A[48:51];
  assign BRAM_Din_A[48:51] = pgassign99[3:0];
  assign pgassign100[3:3] = BRAM_WEN_A[6:6];
  assign pgassign100[2:2] = BRAM_WEN_A[6:6];
  assign pgassign100[1:1] = BRAM_WEN_A[6:6];
  assign pgassign100[0:0] = BRAM_WEN_A[6:6];
  assign pgassign101[14:14] = 1'b1;
  assign pgassign101[13:2] = BRAM_Addr_B[17:28];
  assign pgassign101[1:0] = 2'b00;
  assign pgassign102[31:4] = 28'b0000000000000000000000000000;
  assign pgassign102[3:0] = BRAM_Dout_B[48:51];
  assign BRAM_Din_B[48:51] = pgassign103[3:0];
  assign pgassign104[3:3] = BRAM_WEN_B[6:6];
  assign pgassign104[2:2] = BRAM_WEN_B[6:6];
  assign pgassign104[1:1] = BRAM_WEN_B[6:6];
  assign pgassign104[0:0] = BRAM_WEN_B[6:6];
  assign pgassign105[14:14] = 1'b1;
  assign pgassign105[13:2] = BRAM_Addr_A[17:28];
  assign pgassign105[1:0] = 2'b00;
  assign pgassign106[31:4] = 28'b0000000000000000000000000000;
  assign pgassign106[3:0] = BRAM_Dout_A[52:55];
  assign BRAM_Din_A[52:55] = pgassign107[3:0];
  assign pgassign108[3:3] = BRAM_WEN_A[6:6];
  assign pgassign108[2:2] = BRAM_WEN_A[6:6];
  assign pgassign108[1:1] = BRAM_WEN_A[6:6];
  assign pgassign108[0:0] = BRAM_WEN_A[6:6];
  assign pgassign109[14:14] = 1'b1;
  assign pgassign109[13:2] = BRAM_Addr_B[17:28];
  assign pgassign109[1:0] = 2'b00;
  assign pgassign110[31:4] = 28'b0000000000000000000000000000;
  assign pgassign110[3:0] = BRAM_Dout_B[52:55];
  assign BRAM_Din_B[52:55] = pgassign111[3:0];
  assign pgassign112[3:3] = BRAM_WEN_B[6:6];
  assign pgassign112[2:2] = BRAM_WEN_B[6:6];
  assign pgassign112[1:1] = BRAM_WEN_B[6:6];
  assign pgassign112[0:0] = BRAM_WEN_B[6:6];
  assign pgassign113[14:14] = 1'b1;
  assign pgassign113[13:2] = BRAM_Addr_A[17:28];
  assign pgassign113[1:0] = 2'b00;
  assign pgassign114[31:4] = 28'b0000000000000000000000000000;
  assign pgassign114[3:0] = BRAM_Dout_A[56:59];
  assign BRAM_Din_A[56:59] = pgassign115[3:0];
  assign pgassign116[3:3] = BRAM_WEN_A[7:7];
  assign pgassign116[2:2] = BRAM_WEN_A[7:7];
  assign pgassign116[1:1] = BRAM_WEN_A[7:7];
  assign pgassign116[0:0] = BRAM_WEN_A[7:7];
  assign pgassign117[14:14] = 1'b1;
  assign pgassign117[13:2] = BRAM_Addr_B[17:28];
  assign pgassign117[1:0] = 2'b00;
  assign pgassign118[31:4] = 28'b0000000000000000000000000000;
  assign pgassign118[3:0] = BRAM_Dout_B[56:59];
  assign BRAM_Din_B[56:59] = pgassign119[3:0];
  assign pgassign120[3:3] = BRAM_WEN_B[7:7];
  assign pgassign120[2:2] = BRAM_WEN_B[7:7];
  assign pgassign120[1:1] = BRAM_WEN_B[7:7];
  assign pgassign120[0:0] = BRAM_WEN_B[7:7];
  assign pgassign121[14:14] = 1'b1;
  assign pgassign121[13:2] = BRAM_Addr_A[17:28];
  assign pgassign121[1:0] = 2'b00;
  assign pgassign122[31:4] = 28'b0000000000000000000000000000;
  assign pgassign122[3:0] = BRAM_Dout_A[60:63];
  assign BRAM_Din_A[60:63] = pgassign123[3:0];
  assign pgassign124[3:3] = BRAM_WEN_A[7:7];
  assign pgassign124[2:2] = BRAM_WEN_A[7:7];
  assign pgassign124[1:1] = BRAM_WEN_A[7:7];
  assign pgassign124[0:0] = BRAM_WEN_A[7:7];
  assign pgassign125[14:14] = 1'b1;
  assign pgassign125[13:2] = BRAM_Addr_B[17:28];
  assign pgassign125[1:0] = 2'b00;
  assign pgassign126[31:4] = 28'b0000000000000000000000000000;
  assign pgassign126[3:0] = BRAM_Dout_B[60:63];
  assign BRAM_Din_B[60:63] = pgassign127[3:0];
  assign pgassign128[3:3] = BRAM_WEN_B[7:7];
  assign pgassign128[2:2] = BRAM_WEN_B[7:7];
  assign pgassign128[1:1] = BRAM_WEN_B[7:7];
  assign pgassign128[0:0] = BRAM_WEN_B[7:7];
  assign net_gnd0 = 1'b0;
  assign net_gnd4[3:0] = 4'b0000;
  assign net_vcc0 = 1'b1;

  // synthesis attribute WRITE_MODE_A of ramb16_0 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_0 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_0 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_0 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_0 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_0 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_0 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_0 is "NONE";
  RAMB16
    ramb16_0 (
      .ADDRA ( pgassign1 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign2 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign3 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign4 ),
      .ADDRB ( pgassign5 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign6 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign7 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign8 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_0 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_0 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_0 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_0 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_0 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_0 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_0 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_0 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_1 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_1 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_1 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_1 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_1 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_1 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_1 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_1 is "NONE";
  RAMB16
    ramb16_1 (
      .ADDRA ( pgassign9 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign10 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign11 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign12 ),
      .ADDRB ( pgassign13 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign14 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign15 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign16 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_1 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_1 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_1 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_1 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_1 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_1 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_1 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_1 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_2 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_2 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_2 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_2 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_2 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_2 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_2 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_2 is "NONE";
  RAMB16
    ramb16_2 (
      .ADDRA ( pgassign17 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign18 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign19 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign20 ),
      .ADDRB ( pgassign21 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign22 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign23 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign24 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_2 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_2 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_2 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_2 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_2 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_2 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_2 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_2 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_3 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_3 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_3 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_3 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_3 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_3 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_3 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_3 is "NONE";
  RAMB16
    ramb16_3 (
      .ADDRA ( pgassign25 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign26 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign27 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign28 ),
      .ADDRB ( pgassign29 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign30 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign31 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign32 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_3 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_3 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_3 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_3 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_3 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_3 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_3 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_3 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_4 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_4 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_4 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_4 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_4 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_4 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_4 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_4 is "NONE";
  RAMB16
    ramb16_4 (
      .ADDRA ( pgassign33 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign34 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign35 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign36 ),
      .ADDRB ( pgassign37 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign38 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign39 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign40 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_4 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_4 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_4 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_4 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_4 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_4 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_4 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_4 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_5 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_5 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_5 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_5 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_5 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_5 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_5 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_5 is "NONE";
  RAMB16
    ramb16_5 (
      .ADDRA ( pgassign41 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign42 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign43 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign44 ),
      .ADDRB ( pgassign45 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign46 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign47 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign48 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_5 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_5 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_5 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_5 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_5 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_5 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_5 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_5 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_6 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_6 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_6 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_6 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_6 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_6 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_6 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_6 is "NONE";
  RAMB16
    ramb16_6 (
      .ADDRA ( pgassign49 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign50 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign51 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign52 ),
      .ADDRB ( pgassign53 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign54 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign55 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign56 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_6 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_6 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_6 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_6 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_6 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_6 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_6 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_6 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_7 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_7 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_7 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_7 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_7 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_7 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_7 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_7 is "NONE";
  RAMB16
    ramb16_7 (
      .ADDRA ( pgassign57 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign58 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign59 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign60 ),
      .ADDRB ( pgassign61 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign62 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign63 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign64 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_7 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_7 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_7 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_7 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_7 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_7 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_7 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_7 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_8 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_8 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_8 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_8 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_8 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_8 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_8 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_8 is "NONE";
  RAMB16
    ramb16_8 (
      .ADDRA ( pgassign65 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign66 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign67 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign68 ),
      .ADDRB ( pgassign69 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign70 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign71 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign72 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_8 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_8 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_8 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_8 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_8 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_8 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_8 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_8 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_9 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_9 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_9 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_9 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_9 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_9 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_9 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_9 is "NONE";
  RAMB16
    ramb16_9 (
      .ADDRA ( pgassign73 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign74 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign75 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign76 ),
      .ADDRB ( pgassign77 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign78 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign79 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign80 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_9 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_9 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_9 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_9 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_9 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_9 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_9 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_9 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_10 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_10 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_10 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_10 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_10 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_10 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_10 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_10 is "NONE";
  RAMB16
    ramb16_10 (
      .ADDRA ( pgassign81 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign82 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign83 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign84 ),
      .ADDRB ( pgassign85 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign86 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign87 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign88 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_10 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_10 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_10 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_10 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_10 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_10 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_10 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_10 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_11 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_11 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_11 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_11 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_11 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_11 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_11 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_11 is "NONE";
  RAMB16
    ramb16_11 (
      .ADDRA ( pgassign89 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign90 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign91 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign92 ),
      .ADDRB ( pgassign93 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign94 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign95 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign96 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_11 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_11 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_11 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_11 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_11 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_11 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_11 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_11 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_12 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_12 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_12 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_12 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_12 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_12 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_12 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_12 is "NONE";
  RAMB16
    ramb16_12 (
      .ADDRA ( pgassign97 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign98 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign99 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign100 ),
      .ADDRB ( pgassign101 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign102 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign103 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign104 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_12 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_12 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_12 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_12 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_12 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_12 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_12 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_12 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_13 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_13 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_13 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_13 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_13 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_13 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_13 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_13 is "NONE";
  RAMB16
    ramb16_13 (
      .ADDRA ( pgassign105 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign106 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign107 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign108 ),
      .ADDRB ( pgassign109 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign110 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign111 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign112 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_13 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_13 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_13 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_13 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_13 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_13 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_13 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_13 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_14 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_14 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_14 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_14 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_14 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_14 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_14 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_14 is "NONE";
  RAMB16
    ramb16_14 (
      .ADDRA ( pgassign113 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign114 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign115 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign116 ),
      .ADDRB ( pgassign117 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign118 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign119 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign120 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_14 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_14 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_14 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_14 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_14 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_14 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_14 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_14 is NONE;


  // synthesis attribute WRITE_MODE_A of ramb16_15 is "WRITE_FIRST";
  // synthesis attribute WRITE_MODE_B of ramb16_15 is "WRITE_FIRST";
  // synthesis attribute READ_WIDTH_A of ramb16_15 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_15 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_15 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_15 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_15 is "NONE";
  // synthesis attribute RAM_EXTENSION_B of ramb16_15 is "NONE";
  RAMB16
    ramb16_15 (
      .ADDRA ( pgassign121 ),
      .CASCADEINA ( net_gnd0 ),
      .CASCADEOUTA (  ),
      .CLKA ( BRAM_Clk_A ),
      .DIA ( pgassign122 ),
      .DIPA ( net_gnd4 ),
      .DOA ( pgassign123 ),
      .DOPA (  ),
      .ENA ( BRAM_EN_A ),
      .REGCEA ( net_vcc0 ),
      .SSRA ( BRAM_Rst_A ),
      .WEA ( pgassign124 ),
      .ADDRB ( pgassign125 ),
      .CASCADEINB ( net_gnd0 ),
      .CASCADEOUTB (  ),
      .CLKB ( BRAM_Clk_B ),
      .DIB ( pgassign126 ),
      .DIPB ( net_gnd4 ),
      .DOB ( pgassign127 ),
      .DOPB (  ),
      .ENB ( BRAM_EN_B ),
      .REGCEB ( net_vcc0 ),
      .SSRB ( BRAM_Rst_B ),
      .WEB ( pgassign128 )
    );
  // synthesis attribute WRITE_MODE_A of ramb16_15 is WRITE_FIRST;
  // synthesis attribute WRITE_MODE_B of ramb16_15 is WRITE_FIRST;
  // synthesis attribute READ_WIDTH_A of ramb16_15 is 4;
  // synthesis attribute READ_WIDTH_B of ramb16_15 is 4;
  // synthesis attribute WRITE_WIDTH_A of ramb16_15 is 4;
  // synthesis attribute WRITE_WIDTH_B of ramb16_15 is 4;
  // synthesis attribute RAM_EXTENSION_A of ramb16_15 is NONE;
  // synthesis attribute RAM_EXTENSION_B of ramb16_15 is NONE;


endmodule


