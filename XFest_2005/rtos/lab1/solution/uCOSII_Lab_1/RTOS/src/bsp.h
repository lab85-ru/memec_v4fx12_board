/*
*********************************************************************************************************
*                                                uC/OS-II
*                                          The Real-Time Kernel
*
*                            (c) Copyright 1992-2003, Micrium, Inc., Weston, FL
*                                           All Rights Reserved
*
*                                          Board Support Package
*********************************************************************************************************
*/

/*
*********************************************************************************************************
*                                             PROTOTYPES
*********************************************************************************************************
*/

void		BSP_InitIO(void);
void 		Disp_7SegVal(Xuint8 digit, Xuint8 val);
void		Disp_Icon(Xuint8 segment);
Xuint8 		Get_7SegVal(Xuint8 digit);
Xuint32 	SetLEDBank(Xuint8 value);
void 		SimulateCpuLoading();
