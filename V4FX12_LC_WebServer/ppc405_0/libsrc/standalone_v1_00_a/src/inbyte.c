#include "xparameters.h"
#include "xuartns550_l.h"

char inbyte(void) {
	 return XUartNs550_RecvByte(STDIN_BASEADDRESS);
}
