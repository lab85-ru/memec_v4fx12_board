#include "xparameters.h"
#include "xuartns550_l.h"

void outbyte(char c) {
	 XUartNs550_SendByte(STDOUT_BASEADDRESS, c);
}
