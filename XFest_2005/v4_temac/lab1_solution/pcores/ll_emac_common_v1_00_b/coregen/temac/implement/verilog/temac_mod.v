/* $Revision: 1.2.2.1 $ $Date: 2004/08/02 13:07:47 $
 * Title       : Verilog component declaration for temac (the tri-mode MAC core)
 * Project     : Tri-Mode Ethernet MAC Core
 * File        : temac_mod.v
 * Author      : Xilinx Inc.
 * Description : This module holds the Verilog component declaration for temac 
 * (the Tri-Mode MAC core).
 * Copyright 2003 Xilinx Inc.
 */


/****************************************************************************
 * Component Declaration for trimac (the Tri-Mode MAC core).
 ****************************************************************************/
 module temac
    ( reset,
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

      corehassgmii
      );

  // Port declarations

  input           reset;

  output [7:0]    emacphytxd;
  output          emacphytxen;
  output          emacphytxer;
  input           phyemaccrs;
  input           phyemaccol;
  input [7:0]     phyemacrxd;
  input           phyemacrxdv;
  input           phyemacrxer;
  output          emacphymclkout;
  output          emacphymdtri;
  output          emacphymdout;
  input           phyemacmdin;
      
  input [7:0]     clientemactxd;
  input           clientemactxdvld;
  output          emacclienttxack;
  input           clientemactxunderrun;
  output          emacclienttxcollision;
  output          emacclienttxretransmit;
  input [7:0]     clientemactxifgdelay;
  input           clientemacpausereq;
  input [15:0]    clientemacpauseval;

  output [7:0]    emacclientrxd;
  output          emacclientrxdvld;
  output          emacclientrxgoodframe;
  output          emacclientrxbadframe;
       
  output [31:0]   emacclienttxstats;
  output          emacclienttxstatsvld;

  output [26:0]   emacclientrxstats;
  output          emacclientrxstatsvld;
  input [47:0]    tieemacunicastaddr;
       
  input           txcoreclk;
  input           rxcoreclk;
  input           txgmiimiiclk;
  input           rxgmiimiiclk;
  output          speedis100;
  output          speedis10100;      
       
  input            hostclk;
  input [1:0]      hostopcode;
  input            hostreq;
  input            hostmiimsel;
  input [9:0]      hostaddr;
  input [31:0]     hostwrdata;
  output           hostmiimrdy;
  output [31:0]    hostrddata;

  input            corehassgmii;

endmodule // temac  
   
