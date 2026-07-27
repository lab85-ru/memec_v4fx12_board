#include "netif/xtopology.h"

int xtopology_n_emacs = 1;

struct xtopology_t xtopology[] = {
	{
		0x81c00000,
		xemac_type_xps_ll_temac,
		0x81800000,
		-1,
	},
};
