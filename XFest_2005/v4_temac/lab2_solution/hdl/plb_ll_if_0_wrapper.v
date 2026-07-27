//-----------------------------------------------------------------------------
// plb_ll_if_0_wrapper.v
//-----------------------------------------------------------------------------

module plb_ll_if_0_wrapper
  (
    PLB_Clk,
    PLB_Rst,
    Sl_addrAck,
    Sl_MErr,
    Sl_MBusy,
    Sl_rdBTerm,
    Sl_rdComp,
    Sl_rdDAck,
    Sl_rdDBus,
    Sl_rdWdAddr,
    Sl_rearbitrate,
    Sl_SSize,
    Sl_wait,
    Sl_wrBTerm,
    Sl_wrComp,
    Sl_wrDAck,
    PLB_ABus,
    PLB_BE,
    PLB_PAValid,
    PLB_RNW,
    PLB_abort,
    PLB_busLock,
    PLB_compress,
    PLB_guarded,
    PLB_lockErr,
    PLB_masterID,
    PLB_MSize,
    PLB_ordered,
    PLB_pendPri,
    PLB_pendReq,
    PLB_reqPri,
    PLB_size,
    PLB_type,
    PLB_rdPrim,
    PLB_SAValid,
    PLB_wrPrim,
    PLB_wrBurst,
    PLB_wrDBus,
    PLB_rdBurst,
    ll_tx_data,
    ll_tx_rem,
    ll_tx_sof_n,
    ll_tx_eof_n,
    ll_tx_sop_n,
    ll_tx_eop_n,
    ll_tx_src_rdy_n,
    ll_tx_dst_rdy_n,
    ll_rx_data,
    ll_rx_rem,
    ll_rx_sof_n,
    ll_rx_eof_n,
    ll_rx_sop_n,
    ll_rx_eop_n,
    ll_rx_src_rdy_n,
    ll_rx_dst_rdy_n
  );
  input PLB_Clk;
  input PLB_Rst;
  output Sl_addrAck;
  output [0:1] Sl_MErr;
  output [0:1] Sl_MBusy;
  output Sl_rdBTerm;
  output Sl_rdComp;
  output Sl_rdDAck;
  output [0:63] Sl_rdDBus;
  output [0:3] Sl_rdWdAddr;
  output Sl_rearbitrate;
  output [0:1] Sl_SSize;
  output Sl_wait;
  output Sl_wrBTerm;
  output Sl_wrComp;
  output Sl_wrDAck;
  input [0:31] PLB_ABus;
  input [0:7] PLB_BE;
  input PLB_PAValid;
  input PLB_RNW;
  input PLB_abort;
  input PLB_busLock;
  input PLB_compress;
  input PLB_guarded;
  input PLB_lockErr;
  input [0:0] PLB_masterID;
  input [0:1] PLB_MSize;
  input PLB_ordered;
  input [0:1] PLB_pendPri;
  input PLB_pendReq;
  input [0:1] PLB_reqPri;
  input [0:3] PLB_size;
  input [0:2] PLB_type;
  input PLB_rdPrim;
  input PLB_SAValid;
  input PLB_wrPrim;
  input PLB_wrBurst;
  input [0:63] PLB_wrDBus;
  input PLB_rdBurst;
  output [31:0] ll_tx_data;
  output [3:0] ll_tx_rem;
  output ll_tx_sof_n;
  output ll_tx_eof_n;
  output ll_tx_sop_n;
  output ll_tx_eop_n;
  output ll_tx_src_rdy_n;
  input ll_tx_dst_rdy_n;
  input [31:0] ll_rx_data;
  input [3:0] ll_rx_rem;
  input ll_rx_sof_n;
  input ll_rx_eof_n;
  input ll_rx_sop_n;
  input ll_rx_eop_n;
  input ll_rx_src_rdy_n;
  output ll_rx_dst_rdy_n;

  defparam plb_ll_if_0.C_NUM_MASTERS = 2;
  defparam plb_ll_if_0.C_BASEADDR = 'hA010_0000;
  defparam plb_ll_if_0.C_HIGHADDR = 'hA010_00FF;
  defparam plb_ll_if_0.C_PLB_DWIDTH = 64;
  defparam plb_ll_if_0.C_PLB_AWIDTH = 32;
  defparam plb_ll_if_0.C_PLB_MID_WIDTH = 1;
  plb_ll_if
    plb_ll_if_0 (
      .PLB_Clk ( PLB_Clk ),
      .PLB_Rst ( PLB_Rst ),
      .Sl_addrAck ( Sl_addrAck ),
      .Sl_MErr ( Sl_MErr ),
      .Sl_MBusy ( Sl_MBusy ),
      .Sl_rdBTerm ( Sl_rdBTerm ),
      .Sl_rdComp ( Sl_rdComp ),
      .Sl_rdDAck ( Sl_rdDAck ),
      .Sl_rdDBus ( Sl_rdDBus ),
      .Sl_rdWdAddr ( Sl_rdWdAddr ),
      .Sl_rearbitrate ( Sl_rearbitrate ),
      .Sl_SSize ( Sl_SSize ),
      .Sl_wait ( Sl_wait ),
      .Sl_wrBTerm ( Sl_wrBTerm ),
      .Sl_wrComp ( Sl_wrComp ),
      .Sl_wrDAck ( Sl_wrDAck ),
      .PLB_ABus ( PLB_ABus ),
      .PLB_BE ( PLB_BE ),
      .PLB_PAValid ( PLB_PAValid ),
      .PLB_RNW ( PLB_RNW ),
      .PLB_abort ( PLB_abort ),
      .PLB_busLock ( PLB_busLock ),
      .PLB_compress ( PLB_compress ),
      .PLB_guarded ( PLB_guarded ),
      .PLB_lockErr ( PLB_lockErr ),
      .PLB_masterID ( PLB_masterID ),
      .PLB_MSize ( PLB_MSize ),
      .PLB_ordered ( PLB_ordered ),
      .PLB_pendPri ( PLB_pendPri ),
      .PLB_pendReq ( PLB_pendReq ),
      .PLB_reqPri ( PLB_reqPri ),
      .PLB_size ( PLB_size ),
      .PLB_type ( PLB_type ),
      .PLB_rdPrim ( PLB_rdPrim ),
      .PLB_SAValid ( PLB_SAValid ),
      .PLB_wrPrim ( PLB_wrPrim ),
      .PLB_wrBurst ( PLB_wrBurst ),
      .PLB_wrDBus ( PLB_wrDBus ),
      .PLB_rdBurst ( PLB_rdBurst ),
      .ll_tx_data ( ll_tx_data ),
      .ll_tx_rem ( ll_tx_rem ),
      .ll_tx_sof_n ( ll_tx_sof_n ),
      .ll_tx_eof_n ( ll_tx_eof_n ),
      .ll_tx_sop_n ( ll_tx_sop_n ),
      .ll_tx_eop_n ( ll_tx_eop_n ),
      .ll_tx_src_rdy_n ( ll_tx_src_rdy_n ),
      .ll_tx_dst_rdy_n ( ll_tx_dst_rdy_n ),
      .ll_rx_data ( ll_rx_data ),
      .ll_rx_rem ( ll_rx_rem ),
      .ll_rx_sof_n ( ll_rx_sof_n ),
      .ll_rx_eof_n ( ll_rx_eof_n ),
      .ll_rx_sop_n ( ll_rx_sop_n ),
      .ll_rx_eop_n ( ll_rx_eop_n ),
      .ll_rx_src_rdy_n ( ll_rx_src_rdy_n ),
      .ll_rx_dst_rdy_n ( ll_rx_dst_rdy_n )
    );

endmodule

// synthesis attribute x_core_info of plb_ll_if_0_wrapper is plb_ll_if_v1_00_a;

