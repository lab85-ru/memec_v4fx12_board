//-------------------------------------------------------------------------------
//--    _____
//--   /     \
//--  /____   \____
//-- / \===\   \==/
//--/___\===\___\/  AVNET
//--     \======/   DESIGN
//--      \====/    SERVICES
//-------------------------------------------------------------------------------
//--
//-- Title: 	
//-- Program: 	
//-- Filename:	function.h
//--
//-- FPGA: 		
//-- Author(s):	Nasser Poureh
//-- Date:		
//--
//-- Purpose:
//--
//-- Disclaimer:
//--	Avnet, Inc. makes no warranty for the use of this code or design.  
//--	This code is provided  "As Is". Avnet, Inc assumes no responsibility for 
//--	any errors, which may appear in this code, nor does it make a commitment 
//--	to update the information contained herein. Avnet, Inc specifically 
//--	disclaims any implied warranties of fitness for a particular purpose.
//--       			 Copyright (c) 2005 Avnet, Inc.
//--               			 All rights reserved.
//--
//-------------------------------------------------------------------------------
//-- Revision List
//-- Version		Date		Changes
//-- 1.0					
//--							
//-------------------------------------------------------------------------------

#include "xuartlite_l.h"
#include "xparameters.h"


extern void _wait(int loop_count);
extern void printf_uart(char *s);
extern void printf_data(int data, int start_shift, int end_shift);
extern void initialize_all();
extern void user_led_write(int data);

