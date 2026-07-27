#include "xbasic_types.h"
#include "xintc_l.h"
#include "xparameters.h"
extern void timer_int_handler (void *);


XIntc_VectorTableEntry XIntc_InterruptVectorTable[XPAR_INTC_MAX_NUM_INTR_INPUTS] = {
	{
		timer_int_handler,
		(void *) XPAR_MYTIMER_BASEADDR
	}
};
Xuint32 XIntc_AckBeforeService = XPAR_MYINTC_KIND_OF_INTR;
