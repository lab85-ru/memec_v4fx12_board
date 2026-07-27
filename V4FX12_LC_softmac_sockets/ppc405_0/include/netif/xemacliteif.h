/*
 * Copyright (c) 2001, 2002, 2003 Xilinx, Inc.
 * All rights reserved.
 * 
 * Redistribution and use in source and binary forms, with or without 
 * modification, are permitted provided that the following conditions 
 * are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice,
 *    this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright notice,
 *    this list of conditions and the following disclaimer in the documentation
 *    and/or other materials provided with the distribution.
 * 3. The name of the author may not be used to endorse or promote products
 *    derived from this software without specific prior written permission. 
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED 
 * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF 
 * MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO 
 * EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, 
 * SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
 * PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; 
 * OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, 
 * WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR 
 * OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF 
 * ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 * This file is part of the lwIP TCP/IP stack.
 * 
 * Author: Sathya Thammanur <sathyanarayanan.thammanur@xilinx.com>
 *
 */

#ifndef __NETIF_XEMACLITEIF_H__
#define __NETIF_XEMACLITEIF_H__

#include "lwip/netif.h"
#include "netif/etharp.h"
#include "xemaclite.h"
#include "xstatus.h"

void xemacliteif_setmac(u32_t index, u8_t *addr);
u8_t * xemacliteif_getmac(u32_t index);
err_t xemacliteif_init(struct netif *netif);
void xemacliteif_input(void *CallBackRef);
   
/**
 * This typedef contains configuration information for an xemac instance.
 */
typedef struct
{
   Xuint32 DevId;
   struct eth_addr ethaddr;
   XEmacLite* instance_ptr;
} XEmacLiteIf_Config;

/* Minimum ethernet frame size */

#define XEL_MIN_MTU_SIZE 46
#define XEL_MIN_FRAME_SIZE (XEL_HEADER_SIZE+XEL_MIN_MTU_SIZE)

#endif /* __NETIF_XEMACLITEIF_H__ */
