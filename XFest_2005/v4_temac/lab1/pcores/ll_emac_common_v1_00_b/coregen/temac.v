/*******************************************************************************
*     This file is owned and controlled by Xilinx and must be used             *
*     solely for design, simulation, implementation and creation of            *
*     design files limited to Xilinx devices or technologies. Use              *
*     with non-Xilinx devices or technologies is expressly prohibited          *
*     and immediately terminates your license.                                 *
*                                                                              *
*     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"            *
*     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR                  *
*     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION          *
*     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION              *
*     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS                *
*     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,                  *
*     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE         *
*     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY                 *
*     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE                  *
*     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR           *
*     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF          *
*     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS          *
*     FOR A PARTICULAR PURPOSE.                                                *
*                                                                              *
*     Xilinx products are not intended for use in life support                 *
*     appliances, devices, or systems. Use in such applications are            *
*     expressly prohibited.                                                    *
*                                                                              *
*     (c) Copyright 1995-2004 Xilinx, Inc.                                     *
*     All rights reserved.                                                     *
*******************************************************************************/
// The synopsys directives "translate_off/translate_on" specified below are
// supported by XST, FPGA Compiler II, Mentor Graphics and Synplicity synthesis
// tools. Ensure they are correct for your synthesis tool(s).

// You must compile the wrapper file temac.v when simulating
// the core, temac. When compiling the wrapper file, be sure to
// reference the XilinxCoreLib Verilog simulation library. For detailed
// instructions, please refer to the "CORE Generator Guide".

module temac (
	reset,
	emacphytxd,
	emacphytxen,
	emacphytxer,
	phyemaccrs,
	phyemaccol,
	phyemacrxd,
	phyemacrxdv,
	phyemacrxer,
	emacphymclkout,
	emacphymdtri,
	emacphymdout,
	phyemacmdin,
	clientemactxd,
	clientemactxdvld,
	emacclienttxack,
	clientemactxunderrun,
	emacclienttxcollision,
	emacclienttxretransmit,
	clientemactxifgdelay,
	clientemacpausereq,
	clientemacpauseval,
	emacclientrxd,
	emacclientrxdvld,
	emacclientrxgoodframe,
	emacclientrxbadframe,
	emacclienttxstats,
	emacclienttxstatsvld,
	emacclientrxstats,
	emacclientrxstatsvld,
	tieemacunicastaddr,
	txcoreclk,
	rxcoreclk,
	txgmiimiiclk,
	rxgmiimiiclk,
	speedis100,
	speedis10100,
	hostclk,
	hostopcode,
	hostreq,
	hostmiimsel,
	hostaddr,
	hostwrdata,
	hostmiimrdy,
	hostrddata,
	corehassgmii);

input reset;
output [7 : 0] emacphytxd;
output emacphytxen;
output emacphytxer;
input phyemaccrs;
input phyemaccol;
input [7 : 0] phyemacrxd;
input phyemacrxdv;
input phyemacrxer;
output emacphymclkout;
output emacphymdtri;
output emacphymdout;
input phyemacmdin;
input [7 : 0] clientemactxd;
input clientemactxdvld;
output emacclienttxack;
input clientemactxunderrun;
output emacclienttxcollision;
output emacclienttxretransmit;
input [7 : 0] clientemactxifgdelay;
input clientemacpausereq;
input [15 : 0] clientemacpauseval;
output [7 : 0] emacclientrxd;
output emacclientrxdvld;
output emacclientrxgoodframe;
output emacclientrxbadframe;
output [31 : 0] emacclienttxstats;
output emacclienttxstatsvld;
output [26 : 0] emacclientrxstats;
output emacclientrxstatsvld;
input [47 : 0] tieemacunicastaddr;
input txcoreclk;
input rxcoreclk;
input txgmiimiiclk;
input rxgmiimiiclk;
output speedis100;
output speedis10100;
input hostclk;
input [1 : 0] hostopcode;
input hostreq;
input hostmiimsel;
input [9 : 0] hostaddr;
input [31 : 0] hostwrdata;
output hostmiimrdy;
output [31 : 0] hostrddata;
input corehassgmii;

// synopsys translate_off

	TRIMAC #(
		1,	// c_add_filter
		"virtex2p",	// c_family
		1,	// c_has_gmii
		1,	// c_has_host
		0)	// c_has_rgmii
	inst (
		.RESET(reset),
		.EMACPHYTXD(emacphytxd),
		.EMACPHYTXEN(emacphytxen),
		.EMACPHYTXER(emacphytxer),
		.PHYEMACCRS(phyemaccrs),
		.PHYEMACCOL(phyemaccol),
		.PHYEMACRXD(phyemacrxd),
		.PHYEMACRXDV(phyemacrxdv),
		.PHYEMACRXER(phyemacrxer),
		.EMACPHYMCLKOUT(emacphymclkout),
		.EMACPHYMDTRI(emacphymdtri),
		.EMACPHYMDOUT(emacphymdout),
		.PHYEMACMDIN(phyemacmdin),
		.CLIENTEMACTXD(clientemactxd),
		.CLIENTEMACTXDVLD(clientemactxdvld),
		.EMACCLIENTTXACK(emacclienttxack),
		.CLIENTEMACTXUNDERRUN(clientemactxunderrun),
		.EMACCLIENTTXCOLLISION(emacclienttxcollision),
		.EMACCLIENTTXRETRANSMIT(emacclienttxretransmit),
		.CLIENTEMACTXIFGDELAY(clientemactxifgdelay),
		.CLIENTEMACPAUSEREQ(clientemacpausereq),
		.CLIENTEMACPAUSEVAL(clientemacpauseval),
		.EMACCLIENTRXD(emacclientrxd),
		.EMACCLIENTRXDVLD(emacclientrxdvld),
		.EMACCLIENTRXGOODFRAME(emacclientrxgoodframe),
		.EMACCLIENTRXBADFRAME(emacclientrxbadframe),
		.EMACCLIENTTXSTATS(emacclienttxstats),
		.EMACCLIENTTXSTATSVLD(emacclienttxstatsvld),
		.EMACCLIENTRXSTATS(emacclientrxstats),
		.EMACCLIENTRXSTATSVLD(emacclientrxstatsvld),
		.TIEEMACUNICASTADDR(tieemacunicastaddr),
		.TXCORECLK(txcoreclk),
		.RXCORECLK(rxcoreclk),
		.TXGMIIMIICLK(txgmiimiiclk),
		.RXGMIIMIICLK(rxgmiimiiclk),
		.SPEEDIS100(speedis100),
		.SPEEDIS10100(speedis10100),
		.HOSTCLK(hostclk),
		.HOSTOPCODE(hostopcode),
		.HOSTREQ(hostreq),
		.HOSTMIIMSEL(hostmiimsel),
		.HOSTADDR(hostaddr),
		.HOSTWRDATA(hostwrdata),
		.HOSTMIIMRDY(hostmiimrdy),
		.HOSTRDDATA(hostrddata),
		.COREHASSGMII(corehassgmii),
		.TIEEMACCONFIGVEC());


// synopsys translate_on

endmodule

