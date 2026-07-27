//////////////////////////////////////////////////////////////////////////////
//
// $Revision: 1.1 $
// $Date: 2004/10/30 02:50:33 $
//
//////////////////////////////////////////////////////////////////////////////
// reset_control - Reset Control Logic
//////////////////////////////////////////////////////////////////////////////
//
// $xilinx_legal_disclaimer
//
//////////////////////////////////////////////////////////////////////////////
// Filename: reset_control.v
//
// Description:
//  This module handles the various sources of reset - hw, sw
//
//////////////////////////////////////////////////////////////////////////////
// Structure:
//
//
//////////////////////////////////////////////////////////////////////////////
// Author:      CJB
// History:
//
//////////////////////////////////////////////////////////////////////////////
`timescale 1 ns/1 ps

module reset_control #(
  parameter C_RWIDTH = 4      /* MUST BE >= 2 */
) 
(
  // Input Resets
  input         HARD_RESET,
  input         SOFT_PERIPH_RESET,
  input         SOFT_MAC_RESET,
  input         SOFT_PHY_RESET,

  // Output Resets
  output        RESET,
  output        PERIPH_SYS_RESET,
  output        PERIPH_TX_RESET,
  output        PERIPH_RX_RESET,
  output        MAC_RESET,
  output        PHY_RESET_N,

  // Clocks
  input         SYS_CLK,
  input         TX_CLK,
  input         RX_CLK
);

reg   [1:0]           reset_r;
reg   [C_RWIDTH-1:0]  periph_sys_reset_r;
reg   [C_RWIDTH-1:0]  periph_tx_reset_r;
reg   [C_RWIDTH-1:0]  periph_rx_reset_r;
reg   [C_RWIDTH-1:0]  mac_reset_r;
reg   [C_RWIDTH-1:0]  phy_reset_r;

//////////////////////////////////////////////////////////////////////////////
// We should look like only single load on HARD_RESET net
//////////////////////////////////////////////////////////////////////////////
always @(posedge SYS_CLK or posedge HARD_RESET)
  if (HARD_RESET)
    reset_r <= 2'b11;
  else
    reset_r <= {1'b0, reset_r[1]};

assign async_periph_reset = SOFT_PERIPH_RESET | reset_r[0];
assign async_mac_reset = SOFT_MAC_RESET | reset_r[0];

//////////////////////////////////////////////////////////////////////////////
// Peripheral Reset (SYS_CLK, TX_CLK, RX_CLK)
//////////////////////////////////////////////////////////////////////////////
always @(posedge SYS_CLK or posedge async_periph_reset)
  if (async_periph_reset)
    periph_sys_reset_r <= 4'b1111;
  else
    periph_sys_reset_r <= {1'b0, periph_sys_reset_r[C_RWIDTH-1:1]};

always @(posedge TX_CLK or posedge async_periph_reset)
  if (async_periph_reset)
    periph_tx_reset_r <= 4'b1111;
  else
    periph_tx_reset_r <= {1'b0, periph_tx_reset_r[C_RWIDTH-1:1]};

always @(posedge RX_CLK or posedge async_periph_reset)
  if (async_periph_reset)
    periph_rx_reset_r <= 4'b1111;
  else
    periph_rx_reset_r <= {1'b0, periph_rx_reset_r[C_RWIDTH-1:1]};

//////////////////////////////////////////////////////////////////////////////
// EMAC Hardware Reset (SYS_CLK)
//////////////////////////////////////////////////////////////////////////////
always @(posedge SYS_CLK or posedge async_mac_reset)
  if (async_mac_reset)
    mac_reset_r <= 4'b1111;
  else
    mac_reset_r <= {1'b0, mac_reset_r[C_RWIDTH-1:1]};

//////////////////////////////////////////////////////////////////////////////
// PHY Reset, Active Low (SYS_CLK)
//////////////////////////////////////////////////////////////////////////////
always @(posedge SYS_CLK or posedge SOFT_PHY_RESET)
  if (SOFT_PHY_RESET)
    phy_reset_r <= 4'b0000;
  else
    phy_reset_r <= {1'b1, phy_reset_r[C_RWIDTH-1:1]};

//////////////////////////////////////////////////////////////////////////////
// Outputs
//////////////////////////////////////////////////////////////////////////////
assign RESET = reset_r[0];
assign PERIPH_SYS_RESET = periph_sys_reset_r[0];
assign PERIPH_TX_RESET = periph_tx_reset_r[0];
assign PERIPH_RX_RESET = periph_rx_reset_r[0];
assign MAC_RESET = mac_reset_r[0];
assign PHY_RESET_N = phy_reset_r[0];

endmodule

