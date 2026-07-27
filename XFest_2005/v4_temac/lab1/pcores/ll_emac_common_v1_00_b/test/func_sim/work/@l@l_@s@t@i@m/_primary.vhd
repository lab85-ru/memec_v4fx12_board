library verilog;
use verilog.vl_types.all;
entity LL_STIM is
    generic(
        C_STIMFILE      : string  := "./stim/ll_stimfile_list"
    );
    port(
        DATA            : out    vl_logic_vector(31 downto 0);
        \REM\           : out    vl_logic_vector(3 downto 0);
        SOF_N           : out    vl_logic;
        SOP_N           : out    vl_logic;
        EOP_N           : out    vl_logic;
        EOF_N           : out    vl_logic;
        SRC_RDY_N       : out    vl_logic;
        DST_RDY_N       : in     vl_logic;
        TESTS_COMPLETE  : out    vl_logic;
        START_TESTS     : in     vl_logic;
        CLK             : in     vl_logic;
        RESET           : in     vl_logic
    );
end LL_STIM;
