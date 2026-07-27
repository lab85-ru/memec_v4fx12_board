library verilog;
use verilog.vl_types.all;
entity LL_DST_IF is
    generic(
        C_DWIDTH        : integer := 32;
        C_LOG2_BYTES    : integer := 2;
        C_REGISTER_DATA : integer := 0
    );
    port(
        HEADER_VLD      : out    vl_logic;
        PAYLOAD_VLD     : out    vl_logic;
        FOOTER_VLD      : out    vl_logic;
        HEADER_STATE    : out    vl_logic;
        PAYLOAD_STATE   : out    vl_logic;
        FOOTER_STATE    : out    vl_logic;
        DOUT            : out    vl_logic_vector;
        DATA_REM_ENC    : out    vl_logic_vector;
        DATA_REM        : out    vl_logic_vector;
        DATA_SOF        : out    vl_logic;
        DATA_EOF        : out    vl_logic;
        DST_RDY_N       : out    vl_logic;
        DIN             : in     vl_logic_vector;
        \REM\           : in     vl_logic_vector;
        SOF_N           : in     vl_logic;
        SOP_N           : in     vl_logic;
        EOP_N           : in     vl_logic;
        EOF_N           : in     vl_logic;
        SRC_RDY_N       : in     vl_logic;
        DATA_RDY        : in     vl_logic;
        CLK             : in     vl_logic;
        RESET           : in     vl_logic
    );
end LL_DST_IF;
