#ifndef LWIP_TXTEST_H
#define LWIP_TXTEST_H

#include "lwip/tcp.h"

#define TXTEST_SERVER_PORT 2000
#define TXTEST_PKT_SIZE 8192

struct TxTest_state {
  char *buf_p;
  int left;
#define FAILED_MAX 8
};

/* Defined in TxTest.c */
extern struct tcp_pcb *tx_pcb;
extern struct TxTest_state *ps;

void send_data(struct tcp_pcb *pcb, struct TxTest_state *ps);
void TxTest_init(void);

#endif
