#ifdef __MICROBLAZE__
#include "mb_interface.h"
#endif

void cpu_invalidate_dcache_range(unsigned addr, unsigned len)
{
#ifdef __MICROBLAZE__
	microblaze_init_dcache_range(addr, len);
#endif
}
