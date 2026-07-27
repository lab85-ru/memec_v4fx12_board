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
// The following must be inserted into your Verilog file for this
// core to be instantiated. Change the instance name and port connections
// (in parentheses) to your own signal names.

//----------- Begin Cut here for INSTANTIATION Template ---// INST_TAG
temac YourInstanceName (
	.reset(reset),
	.emacphytxd(emacphytxd),
	.emacphytxen(emacphytxen),
	.emacphytxer(emacphytxer),
	.phyemaccrs(phyemaccrs),
	.phyemaccol(phyemaccol),
	.phyemacrxd(phyemacrxd),
	.phyemacrxdv(phyemacrxdv),
	.phyemacrxer(phyemacrxer),
	.emacphymclkout(emacphymclkout),
	.emacphymdtri(emacphymdtri),
	.emacphymdout(emacphymdout),
	.phyemacmdin(phyemacmdin),
	.clientemactxd(clientemactxd),
	.clientemactxdvld(clientemactxdvld),
	.emacclienttxack(emacclienttxack),
	.clientemactxunderrun(clientemactxunderrun),
	.emacclienttxcollision(emacclienttxcollision),
	.emacclienttxretransmit(emacclienttxretransmit),
	.clientemactxifgdelay(clientemactxifgdelay),
	.clientemacpausereq(clientemacpausereq),
	.clientemacpauseval(clientemacpauseval),
	.emacclientrxd(emacclientrxd),
	.emacclientrxdvld(emacclientrxdvld),
	.emacclientrxgoodframe(emacclientrxgoodframe),
	.emacclientrxbadframe(emacclientrxbadframe),
	.emacclienttxstats(emacclienttxstats),
	.emacclienttxstatsvld(emacclienttxstatsvld),
	.emacclientrxstats(emacclientrxstats),
	.emacclientrxstatsvld(emacclientrxstatsvld),
	.tieemacunicastaddr(tieemacunicastaddr),
	.txcoreclk(txcoreclk),
	.rxcoreclk(rxcoreclk),
	.txgmiimiiclk(txgmiimiiclk),
	.rxgmiimiiclk(rxgmiimiiclk),
	.speedis100(speedis100),
	.speedis10100(speedis10100),
	.hostclk(hostclk),
	.hostopcode(hostopcode),
	.hostreq(hostreq),
	.hostmiimsel(hostmiimsel),
	.hostaddr(hostaddr),
	.hostwrdata(hostwrdata),
	.hostmiimrdy(hostmiimrdy),
	.hostrddata(hostrddata),
	.corehassgmii(corehassgmii));

// INST_TAG_END ------ End INSTANTIATION Template ---------

// You must compile the wrapper file temac.v when simulating
// the core, temac. When compiling the wrapper file, be sure to
// reference the XilinxCoreLib Verilog simulation library. For detailed
// instructions, please refer to the "CORE Generator Guide".

