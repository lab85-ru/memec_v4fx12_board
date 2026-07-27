/******************************************************************************
* Function name         :  time_of_day.c
* returns               :  
* Created by            :  Nasser Poureh 
* Date Created          :  1/12/04
* Company				:  Insight Electronics
* Description           :  Main Program
* Notes                 :  
******************************************************************************/


#include "xbasic_types.h"
#include "xtime_l.h"



//	array of numbers 0-9 in ASCII
	static char display_data[10] =	{0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39};

//	array of characters A and P in ASCII
	static char am_pm[2] =	{0x41, 0x50};


//	Global variable
	int am_pm_index;
	int time_seconds, time_minutes, time_hours;

	char 	line1[16], line2[16];	// LCD Output buffers



//	Timer function for the Time-Of-Day Timer design

	void timer_update() {

		unsigned int sw_value, PUSH2, PUSH3;

		int time_seconds_one, time_seconds_ten;
		int time_minutes_one, time_minutes_ten;
		int time_hours_one, time_hours_ten;

//		Read PUSH2 and PUSH3 switches and increment the Hours and Minutes if
//		these switches are active.

  		sw_value = GPIO_readSwitch();
  		PUSH3 = sw_value & 0x2;
  		PUSH2 = sw_value & 0x4;

		if (PUSH2 == 0x4) {
			if (time_hours == 12) {
				time_hours = 1;
				am_pm_index = am_pm_index ^ 0x1; 
			}
			else {
				time_hours++;
			}
		}


		if (PUSH3 == 0x2) {
			if (time_minutes == 59) {
				time_minutes = 0;
				if (time_hours == 12) {
					time_hours = 1;
					am_pm_index = am_pm_index ^ 0x1; 
				}
				else {
					time_hours++;
				}
			}
			else {
				time_minutes++;
			}
		}


//		Calculate the "one" and "ten" digits for the current time and display
//		the time on the LCD.

		time_hours_ten = time_hours/10;
		time_hours_one = time_hours - (time_hours_ten * 10);

		time_minutes_ten = time_minutes/10;
		time_minutes_one = time_minutes - (time_minutes_ten * 10);

		time_seconds_ten = time_seconds/10;
		time_seconds_one = time_seconds - (time_seconds_ten * 10);

		strcpy (line1, "  Time of Day   ");

		line2[0] = 0x20;							//	space
		line2[1] = 0x20;							//	space
		line2[2] = display_data[time_hours_ten];
		line2[3] = display_data[time_hours_one];
		line2[4] = 0x3a;							// ":" character
		line2[5] = display_data[time_minutes_ten];
		line2[6] = display_data[time_minutes_one];
		line2[7] = 0x3a;							// ":" character
		line2[8] = display_data[time_seconds_ten];
		line2[9] = display_data[time_seconds_one];
		line2[10] = 0x20;							//	space
		line2[11] = am_pm[am_pm_index];				//	"A" or "P" character
		line2[12] = 0x4d;							//	"M" character
		line2[13] = 0x20;							//	space
		line2[14] = 0x20;							//	space
		line2[15] = 0x20;							//	space


		LCD_Write (line1, line2);


//		Increment the Seconds so that the timer is incemented by a second the next
//		time this function is called.

		if (time_seconds == 59) {
			time_seconds = 0;
			if (time_minutes == 59) {
				time_minutes = 0;
				if (time_hours == 12) {
					time_hours = 1;
					am_pm_index = am_pm_index ^ 0x1; 
				}
				else {
					time_hours++;
				}
			}
			else {
				time_minutes++;
			}
		}
		else {	
    		time_seconds++;
		}

	}





main() {

	int temp_data, initial_value;
	int wait_on_sw = 1, LED_loopback_test, loop_count;
	unsigned int sw_value, PUSH4;


//	Global variable initializations

	time_seconds = 0;
	time_minutes = 0;
	time_hours = 12;
	am_pm_index = 0;

   print("-- Entering Time-of-Day --\r\n");

//	LCD initializations
	LCD_Init();


//	Flash the LCD with the "Set Time" and the "12:00:00 AM" until 
//	the PUSH3 is pressed
 
	while (wait_on_sw > 0) {

		strcpy (line1, "    Set Time    ");
		strcpy (line2, "  12:00:00 AM   ");
		LCD_Write (line1, line2);

		usleep(500000);

		strcpy (line1, "    Set Time    ");
		strcpy (line2, "                ");
		LCD_Write (line1, line2);

		usleep(500000);

  		sw_value = GPIO_readSwitch();
  		PUSH4 = sw_value & 0x1;

		if (PUSH4 == 0x1) {
			wait_on_sw = 0;
		}
	}
  

   print("-- Set Timer Done --\r\n");

//	Flash the LEDs once a second and call the timer_update() function
//	to update the time-of-day timer.

	initial_value = 0x8;

	while (1) {
		for (loop_count = 0; loop_count < 4; loop_count++) {
			temp_data = (initial_value >> loop_count);
			GPIO_writeLED(temp_data);

			timer_update();
			sleep(1);
		}
		initial_value = 0x8;
	}
}
  
 
