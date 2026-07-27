MB_OPTS = -mxl-barrel-shift -mno-xl-soft-mul -mxl-pattern-compare -mcpu=v7.00.a
OPT_FLAGS = -O2 -g $(MB_OPTS) $(PROFILE) 
LWIP_OPTS = 
INCLUDES = -Isrc/include -Isrc/include/ipv4 -I../$(PORT)/include
CFLAGS = $(OPT_FLAGS) $(LWIP_OPTS) $(INCLUDES)

VPATH = src/api src/core src/core/ipv4 src/core/ipv6 src/core/snmp src/netif
API_SRCS = api_lib.c api_msg.c err.c sockets.c tcpip.c

CORE_SRCS = tcp_in.c dhcp.c inet.c mem.c memp.c netif.c pbuf.c raw.c stats.c sys.c tcp.c tcp_out.c 
CORE_UDP_SRCS  = udp.c
CORE_IPV6_SRCS = inet6.c 
CORE_IPV4_SRCS = ip_addr.c icmp.c ip.c ip_frag.c
CORE_IPV6_SRCS = ip6_addr.c icmp6.c ip6.c
CORE_SNMP_SRCS = asn1_dec.c asn1_enc.c mib2.c mib_structs.c msg_in.c msg_out.c
CORE_ARP_SRCS  = etharp.c

LWIP_SRCS = $(CORE_SRCS) $(CORE_UDP_SRCS) $(CORE_IPV4_SRCS) $(CORE_ARP_SRCS)
LWIP_OBJS = $(LWIP_SRCS:%.c=%.o)	

all: lwip_obj_dir liblwip4.a

liblwip4.a: $(LWIP_OBJS)
	@echo "Creating $(CURDIR)/$@"
	$(AR) rc $@ obj/*.o

lwip_obj_dir:
	mkdir -p obj

.c.o:
	@echo "Compiling $<"
	$(CC) $(CFLAGS) -c $< -o obj/$@

clean:
	rm -rf liblwip4.a obj
