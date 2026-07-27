//-----------------------------------------------------------------------------
// clocks_0_wrapper.v
//-----------------------------------------------------------------------------

module clocks_0_wrapper
  (
    dcm_clk,
    dcm_rst_n,
    sys_clk,
    sys_clk_n,
    sys_clk90,
    sys_clk270,
    ddr_fb_clk,
    ddr_fb_clk90,
    ddr_fb_clk270,
    dcm_locked,
    proc_clk,
    ps_in,
    ps_incdec
  );
  input dcm_clk;
  input dcm_rst_n;
  output sys_clk;
  output sys_clk_n;
  output sys_clk90;
  output sys_clk270;
  input ddr_fb_clk;
  output ddr_fb_clk90;
  output ddr_fb_clk270;
  output dcm_locked;
  output proc_clk;
  input ps_in;
  input ps_incdec;

  clocks
    clocks_0 (
      .dcm_clk ( dcm_clk ),
      .dcm_rst_n ( dcm_rst_n ),
      .sys_clk ( sys_clk ),
      .sys_clk_n ( sys_clk_n ),
      .sys_clk90 ( sys_clk90 ),
      .sys_clk270 ( sys_clk270 ),
      .ddr_fb_clk ( ddr_fb_clk ),
      .ddr_fb_clk90 ( ddr_fb_clk90 ),
      .ddr_fb_clk270 ( ddr_fb_clk270 ),
      .dcm_locked ( dcm_locked ),
      .proc_clk ( proc_clk ),
      .ps_in ( ps_in ),
      .ps_incdec ( ps_incdec )
    );

endmodule

// synthesis attribute x_core_info of clocks_0_wrapper is clocks_v1_00_c;

