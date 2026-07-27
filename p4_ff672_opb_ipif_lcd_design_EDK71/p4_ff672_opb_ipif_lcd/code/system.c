/******************************************************************************
* Function name         :  system.c
* returns               :  
* Created by            :  Nasser Poureh 
* Date Created          :  10/25/02
* Company				:  Insight Electronics
* Description           :  Main Program
* Notes                 :  
******************************************************************************/


#include "xparameters.h"
#include "lcd.h"



//	This simple program initializes the lcd at the beginning of the program
//	and then writes LCD Interface to the line 1 and Using OPB IPIF to the
//	line 2 of the lcd panel. At the completion of the second write, the lcd
//	line number is set to line 1 for the subsequent writes.

main() {

	lcd_init(XPAR_MYLCD_BASEADDR);
	lcd_write(XPAR_MYLCD_BASEADDR, " LCD Interface  ");
	lcd_line(XPAR_MYLCD_BASEADDR, 2);
	lcd_write(XPAR_MYLCD_BASEADDR, " Using OPB IPIF ");
	lcd_line(XPAR_MYLCD_BASEADDR, 1);
}
  
 
