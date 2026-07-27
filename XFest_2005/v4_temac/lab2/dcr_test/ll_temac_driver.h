#define LL_SOF_MASK         (0x00000100)
#define LL_EOF_MASK         (0x00000080)
#define LL_SOP_MASK         (0x00000040)
#define LL_EOP_MASK         (0x00000020)
#define LL_RX_SRC_RDY_MASK  (0x00000010)
#define LL_REM_MASK         (0x0000000F)

#define TIMEOUT_ERROR                 -1
#define SRC_RDY_TIMEOUT_ERROR         -2
#define SOF_TIMEOUT_ERROR             -3
#define UNKNOWN_ERROR                 -4


int sendFrame(unsigned char *b, int length, unsigned char *bd);
int recvFrame(unsigned char *b, int *length, unsigned char *bd);
