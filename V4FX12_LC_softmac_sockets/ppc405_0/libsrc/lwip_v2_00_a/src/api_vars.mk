# APIFILES: API specific files.
APIFILES=$(LWIPDIR)/api/api_lib.c \
	$(LWIPDIR)/api/api_msg.c \
	$(LWIPDIR)/api/err.c \
	$(LWIPDIR)/api/sockets.c \
	$(LWIPDIR)/api/tcpip.c 

# SYSARCHFILE - sys_arch.c file
SYSARCHFILES=$(ARCHDIR)/sys_arch.c 
