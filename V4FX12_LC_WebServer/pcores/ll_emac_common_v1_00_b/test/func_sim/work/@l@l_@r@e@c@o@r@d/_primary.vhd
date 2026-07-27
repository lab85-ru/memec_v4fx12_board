library verilog;
use verilog.vl_types.all;
entity LL_RECORD is
    generic(
        C_DWIDTH        : integer := 32;
        C_REMWIDTH      : integer := 2;
        C_LOGFILE       : string  := "./ll_log"
    );
    port(
        DATA            : in     vl_logic_vector;
        REM_N           : in     vl_logic_vector;
        SOF_N           : in     vl_logic;
        SOP_N           : in     vl_logic;
        EOP_N           : in     vl_logic;
        EOF_N           : in     vl_logic;
        SRC_RDY_N       : in     vl_logic;
        DST_RDY_N       : in     vl_logic;
        CLK             : in     vl_logic;
        RESET           : in     vl_logic
    );
end LL_RECORD;
