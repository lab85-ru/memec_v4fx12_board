###############################################################################
# Copyright (c) 2001-2003 Swedish Institute of Computer Science.
# All rights reserved. 
#
# Copyright (c) 2003 Xilinx, Inc.
# All rights reserved. 
# 
# Redistribution and use in source and binary forms, with or without 
# modification, are permitted provided that the following conditions 
# are met:
#
# 1. Redistributions of source code must retain the above copyright notice,
#    this list of conditions and the following disclaimer.
# 2. Redistributions in binary form must reproduce the above copyright notice,
#    this list of conditions and the following disclaimer in the documentation
#    and/or other materials provided with the distribution.
# 3. The name of the author may not be used to endorse or promote products
#    derived from this software without specific prior written permission. 
#
# THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED 
# WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF 
# MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO 
# EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, 
# SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO,
# PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; 
# OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, 
# WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR 
# OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF 
# ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#
# XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS".
# BY PROVIDING THIS DESIGN, CODE, OR INFORMATION AS ONE POSSIBLE 
# IMPLEMENTATION OF THIS FEATURE, APPLICATION OR STANDARD, XILINX 
# IS MAKING NO REPRESENTATION THAT THIS IMPLEMENTATION IS FREE FROM 
# ANY CLAIMS OF INFRINGEMENT, AND YOU ARE RESPONSIBLE FOR OBTAINING 
# ANY RIGHTS YOU MAY REQUIRE FOR YOUR IMPLEMENTATION.  XILINX 
# EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH RESPECT TO THE 
# ADEQUACY OF THE IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY 
# WARRANTIES OR REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE 
# FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY 
# AND FITNESS FOR A PARTICULAR PURPOSE.
#
# This file is part of the lwIP TCP/IP stack.
#
# Author: Sathya Thammanur <Sathyanarayanan.Thammanur@xilinx.com>
# Author: Chris Borrelli <Chris.Borrelli@xilinx.com>
#
# $Id: lwip_v2_1_0.tcl,v 1.2 2005/01/10 01:34:55 sathya Exp $
###############################################################################

#-----------
# Globals
#-----------

set emac_list [list]
set emaclite_list [list]
set gemac_list [list]
set emac_mode ""
set emaclite_mode ""

#---------------------------------------------
# lwip_drc - run drc checking (future work)
#---------------------------------------------
proc lwip_drc {libhandle} {
    
    puts "LWIP DRC..."
    
    set sw_proc_handle [xget_libgen_proc_handle]

    # Emac DRC
    set emac_inst_array [xget_handle $libhandle "ARRAY" "emac_instances"]
    if {[string compare -nocase $emac_inst_array ""] != 0} {
	lwip_emac_drc $libhandle
    }
    
    # EmacLite DRC
    set emaclite_inst_array [xget_handle $libhandle "ARRAY" "emaclite_instances"]
    if {[string compare -nocase $emaclite_inst_array ""] != 0} {
	lwip_emaclite_drc $libhandle
    }
    
    if {[string compare -nocase $emac_inst_array ""] == 0 && 
	[string compare -nocase $emaclite_inst_array ""] == 0 } {
	error "lwIP library needs atleast 1 ethernet or 1 ethernetlite device to work. Please add a device to be used with lwIP" "" "mdt_error" 
    }
    
    #-----------------------
    # Check for xilkernel
    #-----------------------
    set api_mode [xget_value $libhandle "PARAMETER" "api_mode"]
    set api_mode [string toupper $api_mode]
    if { [string compare -nocase "SOCKETS_API" $api_mode] == 0} {
	set os_handle [xget_handle $sw_proc_handle "OS"]
	set os_name [xget_value $os_handle "NAME"]
	puts "OS : $os_name"
	if { [string compare -nocase "xilkernel" $os_name] != 0} {
	    error "lwIP with Sockets requires \"xilkernel\" OS for working" "" "mdt_error"
	}
    }
}

proc lwip_emac_drc {libhandle} {
    
    #-------------------------
    # Check mode of ethernet
    #-------------------------
    set emac_mode ""
    set emac_inst_array [xget_handle $libhandle "ARRAY" "emac_instances"]
    set list ""
    set sw_proc_handle [xget_libgen_proc_handle]
    if {[string compare -nocase $emac_inst_array ""] != 0} {
	set emac_inst_array_elems [xget_handle $emac_inst_array "ELEMENTS" "*"]
	puts "XEmac Instances : [llength $emac_inst_array_elems]"
	if {[string compare -nocase $emac_inst_array_elems ""] != 0} {
	    set list $emac_inst_array_elems
	}
	foreach elem $list {
	    set inst [xget_value $elem "PARAMETER" "emac_instname"]
	    set inst_handle [xget_sw_ipinst_handle_from_processor $sw_proc_handle $inst]
	    
	    # check if periph is emac
	    set inst_name [xget_value $inst_handle "VALUE"]
	    if {[string match -nocase "*_ethernet" $inst_name] == 0} {
		error "$inst specified in EMAC_INSTANCES parameter is not of type Ethernet. Please specify an ethernet peripheral for this parameter" "" "mdt_error"
	    }

	    if {[string compare -nocase $inst_handle ""] != 0} {
		set intr_port [xget_value $inst_handle "PORT" "IP2INTC_Irpt"]
		if {[string compare -nocase $intr_port ""] == 0} {
		    if {[string compare -nocase $emac_mode ""] == 0 || 
			[string compare -nocase $emac_mode "polled"] == 0} {
			set emac_mode "polled"
		    } else {
			error "All Ethernet instances connected to lwIP should  work either in Polled mode or in interrupt mode. Mixed modes of ethernet instances not supported" "" "mdt_error" 
		    }
		} else {
		    if {[string compare -nocase $emac_mode ""] == 0 || 
			[string compare -nocase $emac_mode "interrupt"] == 0} {
			set emac_mode "interrupt"
		    } else {
			error "All Ethernet instances connected to lwIP should  work either in Polled mode or all in interrupt mode. Mixed modes of ethernet instances not supported" "" "mdt_error" 
		    }
		}
	    } else {
		error "Ethernet instance $inst specified with lwIP library not found in system" "" "mdt_error"
	    }
	}
    }
}

proc lwip_get_mode {inst_handle} {

    set mode ""
    
    set intr_port [xget_value $inst_handle "PORT" "IP2INTC_Irpt"]
    if {[string compare -nocase $intr_port ""] == 0} {
	set mode "polled"
    } else {
	set mode "interrupt"
    }
    
    return $mode

}

proc lwip_emaclite_drc {libhandle} {


    #----------------------------
    # Check mode of ethernetlite
    #----------------------------
    set emaclite_mode ""
    set emaclite_inst_array [xget_handle $libhandle "ARRAY" "emaclite_instances"]
    set list ""
    set sw_proc_handle [xget_libgen_proc_handle]
    if {[string compare -nocase $emaclite_inst_array ""] != 0} {
	set emaclite_inst_array_elems [xget_handle $emaclite_inst_array "ELEMENTS" "*"]
	puts "XEmacLite Instances : [llength $emaclite_inst_array_elems]"
	if {[string compare -nocase $emaclite_inst_array_elems ""] != 0} {
	    set list $emaclite_inst_array_elems
	}
	foreach elem $list {
	    set inst [xget_value $elem "PARAMETER" "emaclite_instname"]
	    set inst_handle [xget_sw_ipinst_handle_from_processor $sw_proc_handle $inst]
	    
	    # check if periph is emac
	    set inst_name [xget_value $inst_handle "VALUE"]
	    if {[string match -nocase "*_ethernetlite" $inst_name] == 0} {
		error "$inst specified in EMACLITE_INSTANCES parameter is not of type Ethernetlite. Please specify an ethernetlite peripheral for this parameter" "" "mdt_error"
	    }

	    if {[string compare -nocase $inst_handle ""] != 0} {
		set intr_port [xget_value $inst_handle "PORT" "IP2INTC_Irpt"]
		if {[string compare -nocase $intr_port ""] == 0} {
		    if {[string compare -nocase $emaclite_mode ""] == 0 || 
			[string compare -nocase $emaclite_mode "polled"] == 0} {
			set emaclite_mode "polled"
		    } else {
			error "All EthernetLite instances connected to lwIP should  work either in Polled mode or in interrupt mode. Mixed modes of ethernetlite instances not supported" "" "mdt_error" 
		    }
		} else {
		    if {[string compare -nocase $emaclite_mode ""] == 0 || 
			[string compare -nocase $emaclite_mode "interrupt"] == 0} {
			set emaclite_mode "interrupt"
		    } else {
			error "All EthernetLite instances connected to lwIP should  work either in Polled mode or all in interrupt mode. Mixed modes of ethernetlite instances not supported" "" "mdt_error" 
		    }
		}
	    } else {
		error "EthernetLite instance $inst specified with lwIP library not found in system" "" "mdt_error"
	    }
	}
    }

}

#------------------------------------
# generate - generates the .c file
#------------------------------------
proc generate {libhandle} {
    
   variable emac_list
   variable emaclite_list
   variable gemac_list
   variable emac_mode
   variable emaclite_mode

   # generate emac_list of instances to be used with lwip
   set emac_inst_array [xget_handle $libhandle "ARRAY" "emac_instances"]
   if {[string compare -nocase $emac_inst_array ""] != 0} {
       set emac_inst_array_elems [xget_handle $emac_inst_array "ELEMENTS" "*"]
       puts "XEmac Instances : [llength $emac_inst_array_elems]"
       if {[string compare -nocase $emac_inst_array_elems ""] != 0} {
	   set emac_list $emac_inst_array_elems
       }
   }
   
   puts "EmacLite Check in generate"
   # generate emaclite_list of instances to be used with lwip
   set emaclite_inst_array [xget_handle $libhandle "ARRAY" "emaclite_instances"]
   if {[string compare -nocase $emaclite_inst_array ""] != 0} {
       set emaclite_inst_array_elems [xget_handle $emaclite_inst_array "ELEMENTS" "*"]
       puts "XEmacLite Instances : [llength $emaclite_inst_array_elems]"
       if {[string compare -nocase $emaclite_inst_array_elems ""] != 0} {
	   set emaclite_list $emaclite_inst_array_elems
       }
   }
   
   # generate gemac_list of instances to be used with lwip
   #    set gemac_inst_array [xget_handle $libhandle "ARRAY" "gemac_instances"]
   #    if {[string compare -nocase $gemac_inst_array ""] != 0} {
   #       set gemac_inst_array_elems [xget_handle $gemac_inst_array "ELEMENTS" "*"]
   #       puts "XGEmac Instances : [llength $gemac_inst_array_elems]"
   #       if {[string compare -nocase $gemac_inst_array_elems ""] != 0} {
   #          set gemac_list $gemac_inst_array_elems
   #       }
   #    }
   
   # Generate XEmacIf_Config Table in xemacif_g.c file
   if {[string compare -nocase $emac_list ""] != 0} {
       xgen_config_file "xemacif_g.c" "XEmacIf"
   }
   
   # Generate XEmacLiteIf_Config Table in xemacliteif_g.c file
   if {[string compare -nocase $emaclite_list ""] != 0} {
       xgen_config_file "xemacliteif_g.c" "XEmacLiteIf"
   }
   

   # Generate XGEmacIf_Config Table in xgemacif_g.c file
   #    if {[string compare -nocase $gemac_list ""] != 0} {
   #       xgen_config_file "xgemacif_g.c" "XGEmacIf"
   #    }

   puts "Generating lwipopts.h file ..."
   # Generate xiledk_lwipopts.h file
   xgen_opts_file $libhandle
   
   # Generate api_var.mk file for sockets mode
   set api_mode [xget_value $libhandle "PARAMETER" "api_mode"]
   set api_mode [string toupper $api_mode]

   set mode ""
   
   if { [string compare -nocase "SOCKETS_API" $api_mode] == 0} {

       # 1. Generate api_vars.mk file
       set api_mkfilename [file join "src/" "api_vars.mk"] 
       file delete $api_mkfilename
       set config_file [open $api_mkfilename w]
       puts $config_file "# APIFILES: API specific files."
       puts $config_file "APIFILES=\$(LWIPDIR)/api/api_lib.c \\"
       puts $config_file "\t\$(LWIPDIR)/api/api_msg.c \\"
       puts $config_file "\t\$(LWIPDIR)/api/err.c \\"
       puts $config_file "\t\$(LWIPDIR)/api/sockets.c \\"
       puts $config_file "\t\$(LWIPDIR)/api/tcpip.c " 
       puts $config_file ""
       puts $config_file "# SYSARCHFILE - sys_arch.c file"
       puts $config_file "SYSARCHFILES=\$(ARCHDIR)/sys_arch.c "
       
       close $config_file
       
       # 2. Delete & Copy over the right file to xemacif.c, xemacliteif.c if needed
       if {[string compare -nocase $emac_list ""] != 0} {
	   set xemac_file [file join "src/contrib/ports/v2pro/netif/" "xemacif.c"]
	   file delete $xemac_file
	   file copy -force "./src/contrib/ports/v2pro/netif/xemacif_intr_xmk.c" "./src/contrib/ports/v2pro/netif/xemacif.c" 
       }
       if {[string compare -nocase $emaclite_list ""] != 0} {
	   # Delete xemacif.c, xemacliteif.c
	   set xemaclite_file [file join "src/contrib/ports/v2pro/netif/" "xemacliteif.c"]
	   file delete $xemaclite_file
	   file copy -force "./src/contrib/ports/v2pro/netif/xemacliteif_intr_xmk.c" "./src/contrib/ports/v2pro/netif/xemacliteif.c" 
       }
   } else {
       if {[string compare -nocase $emac_list ""] != 0} {
	   # 2. Copy over the right file to xemacif.c 
	   if { [string compare -nocase "polled" $emac_mode] == 0} {
	       file copy -force "./src/contrib/ports/v2pro/netif/xemacif_polled.c" "./src/contrib/ports/v2pro/netif/xemacif.c"
	   } else {
	       file copy -force "./src/contrib/ports/v2pro/netif/xemacif_intr_raw.c" "./src/contrib/ports/v2pro/netif/xemacif.c"
	   }
       }
       if {[string compare -nocase $emaclite_list ""] != 0} {
	   if { [string compare -nocase "polled" $emaclite_mode] == 0} {
	       file copy -force "./src/contrib/ports/v2pro/netif/xemacliteif_polled.c" "./src/contrib/ports/v2pro/netif/xemacliteif.c"
	   } else {
	       file copy -force "./src/contrib/ports/v2pro/netif/xemacliteif_intr_raw.c" "./src/contrib/ports/v2pro/netif/xemacliteif.c"
	   }
       }
   }
}

#------------------------------------------------------------------------------
# xgen_config_file - does the real work of generating a C header file
#------------------------------------------------------------------------------
proc xgen_config_file {file_name if_type} {

    variable emac_list
    variable emaclite_list
    variable gemac_list
    variable emac_mode
    variable emaclite_mode

    lappend list
    set mode ""

    puts "Generating $file_name ..."

    set config_filename [file join "src/contrib/ports/v2pro/netif/" $file_name]
    file delete -force $config_filename

    set config_file [open $config_filename w]
    #    set config_file [open [file join "src" $file_name] w]
    xprint_generated_header $config_file "$if_type Configuration"
    
    puts $config_file "#include \"xparameters.h\""
    set if_file [file join "netif" [format "%s.h" [string tolower $if_type]]]
    puts $config_file "#include \"$if_file\""
    
    if {[string compare -nocase $if_type "XEmacIf"] == 0} {
	puts $config_file "#include \"xemac.h\""
	set list $emac_list
    } elseif {[string compare -nocase $if_type "XEmacLiteIf"] == 0} {
	puts $config_file "#include \"xemaclite.h\""
	set list $emaclite_list
    } elseif {[string compare -nocase $if_type "XGEmacIf"] == 0} {
	puts $config_file "#include \"xgemac.h\""
	set list $gemac_list
    }
    
    # Add xparamets.h
    puts $config_file "#include \"xparameters.h\""
    
    #set list_size [llength $list]
    #puts $config_file "\n/*"
    #puts $config_file " * Number of $if_type Instances"
    #puts $config_file " */\n"
    #puts $config_file [format "#define %s_ConfigTableSize %s" $if_type $list_size]
    
    puts $config_file "\n/*"
    puts $config_file " * The configuration table for devices"
    puts $config_file " */\n"
    puts $config_file [format "%s_Config %s_ConfigTable\[\] =" $if_type $if_type]
    puts $config_file "\{"
    
    set start_comma ""
    
    foreach elem $list {
	puts $config_file [format "%s\t\{" $start_comma]
	set comma ""
	
	if {[string compare -nocase $if_type "XEmacIf"] == 0} {
	    set inst [xget_value $elem "PARAMETER" "emac_instname"]
	    set ethaddr1 [xget_value $elem "PARAMETER" "eth_addr1"]
	    set ethaddr2 [xget_value $elem "PARAMETER" "eth_addr2"]
	    set ethaddr3 [xget_value $elem "PARAMETER" "eth_addr3"]
	    set ethaddr4 [xget_value $elem "PARAMETER" "eth_addr4"]
	    set ethaddr5 [xget_value $elem "PARAMETER" "eth_addr5"]
	    set ethaddr6 [xget_value $elem "PARAMETER" "eth_addr6"]
	} elseif {[string compare -nocase $if_type "XEmacLiteIf"] == 0} {
	    set inst [xget_value $elem "PARAMETER" "emaclite_instname"]
	    set ethaddr1 [xget_value $elem "PARAMETER" "eth_addr1"]
	    set ethaddr2 [xget_value $elem "PARAMETER" "eth_addr2"]
	    set ethaddr3 [xget_value $elem "PARAMETER" "eth_addr3"]
	    set ethaddr4 [xget_value $elem "PARAMETER" "eth_addr4"]
	    set ethaddr5 [xget_value $elem "PARAMETER" "eth_addr5"]
	    set ethaddr6 [xget_value $elem "PARAMETER" "eth_addr6"]
	} elseif {[string compare -nocase $if_type "XGEmacIf"] == 0} {
	    # 	  set inst [xget_value $elem "PARAMETER" "emac_instname"]
	    # 	  set ethaddr1 ""
	    # 	  set ethaddr2 ""
	    # 	  set ethaddr3 ""
	    # 	  set ethaddr4 ""
	    # 	  set ethaddr5 ""
	    # 	  set ethaddr6 ""
	}
	
	# Get the instance handle - 
	# for example, get pointer to an instance named my_opb_ethernet
	set sw_proc_handle [xget_libgen_proc_handle]
	set inst_handle [xget_sw_ipinst_handle_from_processor $sw_proc_handle $inst]
	
	set mode [lwip_get_mode $inst_handle]

	if {[string compare -nocase $if_type "XEmacIf"] == 0} {	
	    set emac_mode $mode
	} elseif {[string compare -nocase $if_type "XEmacLiteIf"] == 0} {
	    set emaclite_mode $mode
	}

	#----------------------
	# generate device id
	#----------------------
	puts -nonewline $config_file [format "%s\t\t%s" $comma [xget_name $inst_handle "DEVICE_ID"]]
	set comma ",\n"
	
	#---------------------
	# generate ethaddr
	#---------------------
	puts -nonewline $config_file [format "%s\t\t{{%s,%s,%s,%s,%s,%s}}" $comma $ethaddr1 $ethaddr2 $ethaddr3 $ethaddr4 $ethaddr5 $ethaddr6]
	
	#-----------------------------------------------------------------------
	# generate instance ptr - always NULL because it is setup at runtime
	#-----------------------------------------------------------------------
	puts -nonewline $config_file [format "%s\t\tNULL" $comma ]
	
	puts -nonewline $config_file [format "\n\t\}" ]
	set start_comma ",\n"
    }
    
    puts $config_file "\n\};"
    close $config_file
}

#-------------------------------------------------
# Generates the Intr Id (MASK) for a MAC instance
#-------------------------------------------------
proc xget_intr_mask {periph_handle port_name} {

    set periph_name [xget_value $periph_handle "NAME"]
    set retval [format "XPAR_%s_%s_MASK" [string toupper $periph_name] [string toupper $port_name]]
    return $retval
}


#-------------------------------------------------
# Get the name used for intc base address
#-------------------------------------------------
proc xget_intc_addr {periph_handle port_name} {

    set intr_port [xget_handle $periph_handle "PORT" $port_name]
    set intr_signal [xget_value $intr_port "VALUE"]
    puts "intr_signal : $intr_signal"

    set mhs_handle [xget_handle $periph_handle "parent"]
    set source_port [xget_hw_connected_ports_handle $mhs_handle $intr_signal "sink"]
    puts "sourceport : $source_port"

    set intc_handle [xget_handle $source_port "parent"]
    set intc_addr "C_BASEADDR"
    set retval [xget_name $intc_handle $intc_addr]
    
    return $retval
}


#------------------------------------------------------------------------------
# xgen_opts_file - Generates xil_lwipopts.h file
#------------------------------------------------------------------------------
proc xgen_opts_file {libhandle} {

    set filename [file join "src/contrib/ports/v2pro" "xiledk_lwipopts.h"] 
    file delete $filename
    set config_file [open $filename w]
    xprint_generated_header $config_file "Xilinx EDK LwIP User Settings"    
    puts $config_file ""
    
    # Get api_mode
    # generate no_sys, lwip_compat_sockets
    
    set api_mode [xget_value $libhandle "PARAMETER" "api_mode"]
    set api_mode [string toupper $api_mode]
    if { [string compare -nocase "RAW_API" $api_mode] == 0} {
	puts $config_file "\#define NO_SYS                          1"
	puts $config_file "\#define LWIP_COMPAT_SOCKETS             0"
    } else {
	puts $config_file "\#define NO_SYS                          0"
	puts $config_file "\#define LWIP_COMPAT_SOCKETS             1"
    }
    puts $config_file ""

    # ------------------------
    # Generate memory options
    # ------------------------
    puts $config_file "/* ---------- Memory options ---------- */"
    set mem_size [xget_value $libhandle "PARAMETER" "mem_size"]
    puts $config_file "\#define MEM_SIZE                        $mem_size"

    set memp_num_pbuf [xget_value $libhandle "PARAMETER" "memp_num_pbuf"]
    puts $config_file "\#define MEMP_NUM_PBUF                   $memp_num_pbuf"

    set memp_num_udp_pcb [xget_value $libhandle "PARAMETER" "memp_num_udp_pcb"]
    puts $config_file "\#define MEMP_NUM_UDP_PCB                $memp_num_udp_pcb"    

    set memp_num_tcp_pcb [xget_value $libhandle "PARAMETER" "memp_num_tcp_pcb"]
    puts $config_file "\#define MEMP_NUM_TCP_PCB                $memp_num_tcp_pcb"    

    set memp_num_tcp_pcb_listen [xget_value $libhandle "PARAMETER" "memp_num_tcp_pcb_listen"]
    puts $config_file "\#define MEMP_NUM_TCP_PCB_LISTEN         $memp_num_tcp_pcb_listen"    

    set memp_num_tcp_seg [xget_value $libhandle "PARAMETER" "memp_num_tcp_seg"]
    puts $config_file "\#define MEMP_NUM_TCP_SEG                $memp_num_tcp_seg"    

    set memp_num_sys_timeout [xget_value $libhandle "PARAMETER" "memp_num_sys_timeout"]
    puts $config_file "\#define MEMP_NUM_SYS_TIMEOUT            $memp_num_sys_timeout"    
    
    puts $config_file ""

    # -------------------------------
    # Generate Socket Memory Options
    # -------------------------------
    set sock_mem_opt [xget_handle $libhandle "PARAMETER" "socket_memory_options"]

    if { [string compare -nocase "SOCKETS_API" $api_mode] == 0} {
	puts $config_file "/* ---------- Socket Memory options ---------- */"
	set memp_num_netbuf [xget_value $libhandle "PARAMETER" "memp_num_netbuf"]
	puts $config_file "\#define MEMP_NUM_NETBUF                 $memp_num_netbuf"

	set memp_num_netconn [xget_value $libhandle "PARAMETER" "memp_num_netconn"]
	puts $config_file "\#define MEMP_NUM_NETCONN                $memp_num_netconn"

	set memp_num_api_msg [xget_value $libhandle "PARAMETER" "memp_num_api_msg"]
	puts $config_file "\#define MEMP_NUM_API_MSG                $memp_num_api_msg"

	set memp_num_tcpip_msg [xget_value $libhandle "PARAMETER" "memp_num_tcpip_msg"]
	puts $config_file "#define MEMP_NUM_TCPIP_MSG              $memp_num_tcpip_msg"

	puts $config_file ""
    }
    
    # ------------------------
    # Generate Pbuf options
    # ------------------------
    puts $config_file "/* ---------- Pbuf options ---------- */"
    set pbuf_pool_size [xget_value $libhandle "PARAMETER" "pbuf_pool_size"]
    puts $config_file "\#define PBUF_POOL_SIZE                  $pbuf_pool_size"

    set pbuf_pool_bufsize [xget_value $libhandle "PARAMETER" "pbuf_pool_bufsize"]
    puts $config_file "\#define PBUF_POOL_BUFSIZE               $pbuf_pool_bufsize"    

    set pbuf_link_hlen [xget_value $libhandle "PARAMETER" "pbuf_link_hlen"]
    puts $config_file "\#define PBUF_LINK_HLEN                  $pbuf_link_hlen"    

    puts $config_file ""
    
    # ---------------------
    # Generate ARP options
    # ---------------------
    puts $config_file "/* ---------- ARP options ---------- */"
    set arp_table_size [xget_value $libhandle "PARAMETER" "arp_table_size"]
    puts $config_file "#define ARP_TABLE_SIZE                  $arp_table_size"

    set arp_queueing [xget_value $libhandle "PARAMETER" "arp_queueing"]
    puts $config_file "\#define ARP_QUEUEING                    $arp_queueing"    

    set arp_queue_first [xget_value $libhandle "PARAMETER" "arp_queue_first"]
    puts $config_file "\#define ARP_QUEUE_FIRST                 $arp_queue_first"    
    
    set etharp_always_insert [xget_value $libhandle "PARAMETER" "etharp_always_insert"]
    puts $config_file "\#define ETHARP_ALWAYS_INSERT            $etharp_always_insert"

    puts $config_file ""
    
    # ---------------------
    # Generate IP options
    # ---------------------
    puts $config_file "/* ---------- IP options ---------- */"

    set ip_forward [xget_value $libhandle "PARAMETER" "ip_forward"]
    puts $config_file "\#define IP_FORWARD                      $ip_forward"

    set ip_options [xget_value $libhandle "PARAMETER" "ip_options"]
    puts $config_file "\#define IP_OPTIONS                      $ip_options"    

    set ip_reassembly [xget_value $libhandle "PARAMETER" "ip_reassembly"]
    puts $config_file "\#define IP_REASSEMBLY                   $ip_reassembly"
    
    set ip_frag [xget_value $libhandle "PARAMETER" "ip_frag"]
    puts $config_file "\#define IP_FRAG                         $ip_frag"
    
    puts $config_file ""
    
    # ----------------------
    # Generate ICMP options
    # ----------------------
    puts $config_file "/* ---------- ICMP options ---------- */"

    set icmp_ttl [xget_value $libhandle "PARAMETER" "icmp_ttl"]
    puts $config_file "\#define ICMP_TTL                        $icmp_ttl"

    puts $config_file ""
    
    # ---------------------
    # Generate UDP options
    # ---------------------
    puts $config_file "/* ---------- UDP options ---------- */"

    set lwip_udp [xget_value $libhandle "PARAMETER" "lwip_udp"]
    if { [string compare -nocase "true" $lwip_udp] == 0} {
	set lwip_udp "1"
    } else {
	set lwip_udp "0"
    }
    puts $config_file "\#define LWIP_UDP                        $lwip_udp"

    set udp_ttl [xget_value $libhandle "PARAMETER" "udp_ttl"]
    puts $config_file "\#define UDP_TTL                         $udp_ttl"

    puts $config_file ""
    
    # ---------------------
    # Generate TCP options
    # ---------------------
    puts $config_file "/* ---------- TCP options ---------- */"

    set lwip_tcp [xget_value $libhandle "PARAMETER" "lwip_tcp"]
    if { [string compare -nocase "true" $lwip_tcp] == 0} {
	set lwip_tcp "1"
    } else {
	set lwip_tcp "0"
    }
    puts $config_file "\#define LWIP_TCP                        $lwip_tcp"

    set tcp_ttl [xget_value $libhandle "PARAMETER" "tcp_ttl"]
    puts $config_file "\#define TCP_TTL                         $tcp_ttl"
    
    set tcp_wnd [xget_value $libhandle "PARAMETER" "tcp_wnd"]
    puts $config_file "\#define TCP_WND                         $tcp_wnd"

    set tcp_maxrtx [xget_value $libhandle "PARAMETER" "tcp_maxrtx"]
    puts $config_file "\#define TCP_MAXRTX                      $tcp_maxrtx"
    
    set tcp_synmaxrtx [xget_value $libhandle "PARAMETER" "tcp_synmaxrtx"]
    puts $config_file "\#define TCP_SYNMAXRTX                   $tcp_synmaxrtx"
    
    set tcp_queue_ooseq [xget_value $libhandle "PARAMETER" "tcp_queue_ooseq"]
    puts $config_file "\#define TCP_QUEUE_OOSEQ                 $tcp_queue_ooseq"
    
    set tcp_mss [xget_value $libhandle "PARAMETER" "tcp_mss"]
    puts $config_file "\#define TCP_MSS                         $tcp_mss"
    
    set tcp_snd_buf [xget_value $libhandle "PARAMETER" "tcp_snd_buf"]
    puts $config_file "\#define TCP_SND_BUF                     $tcp_snd_buf"

    puts $config_file ""

    # ---------------------------------
    # Generate Thread Priority Options
    # ---------------------------------
    if { [string compare -nocase "SOCKETS_API" $api_mode] == 0} {
	puts $config_file "/* ---------- Thread Priority options ---------- */"
	set tcpip_thread_prio [xget_value $libhandle "PARAMETER" "tcpip_thread_prio"]
	puts $config_file "\#define TCPIP_THREAD_PRIO               $tcpip_thread_prio"

	set xmk_lwip_eth_thread_priority [xget_value $libhandle "PARAMETER" "xmk_lwip_eth_thread_priority"]
	puts $config_file "\#define XMK_LWIP_ETH_THREAD_PRIORITY                   $xmk_lwip_eth_thread_priority"

	puts $config_file ""
    }
    
    # ---------------------------------
    # Generate lwIP stats and debug
    # ---------------------------------
    puts $config_file "/* ---------- Statistics options ---------- */"
    set lwip_stats [xget_value $libhandle "PARAMETER" "lwip_stats"]
    puts $config_file "\#define LWIP_STATS                     $lwip_stats"
	puts $config_file "\#define LWIP_STATS_DISPLAY             $lwip_stats"
    puts $config_file ""

    puts $config_file "/* ---------- Debug options ---------- */"
    set lwip_debug [xget_value $libhandle "PARAMETER" "lwip_debug"]
    if { [string compare -nocase "true" $lwip_debug] == 0} {
	puts $config_file "\#define LWIP_DEBUG                     "
	puts $config_file ""
    }
    
    # close config_file
    close $config_file
}

#------------------------------------------------------
# post_generate - doesn't do anything at the moment
#------------------------------------------------------
proc post_generate {libhandle} {

}

#-------------------------------------------------
# execs_generate
# This procedure builds the liblwipv4.a
# library.
#-------------------------------------------------
proc execs_generate {libhandle} {
    global errorCode
    global errorInfo
    global tcl_platform 

    # Remove Makefile from the local area
    file delete -force "./src/Makefile"
    
    puts "\n********************************"
    puts " Building lwIP library"
    puts "********************************\n"

    set sw_proc_handle [xget_libgen_proc_handle]
    set prochandle [xget_handle $sw_proc_handle "IPINST"]
    set proc_name [xget_value $prochandle "NAME"]
    set proctype [xget_value $prochandle "OPTION" "IPNAME"]

    puts "Processor: $proc_name"
    
    set makefile ""
    
    switch $proctype {
	"microblaze" { 
	    file copy -force "./src/Makefile_mb" "./src/Makefile"
	}
	"ppc405"  {
	    file copy -force "./src/Makefile_ppc" "./src/Makefile"
	}
	"ppc405_virtex4"  {
	    file copy -force "./src/Makefile_ppc" "./src/Makefile"
	}
	"default" {
	    error "unknown processor type $proctype\n" "" "mdt_error"
	}
    }
    
    file delete -force "./src/Makefile_mb"
    file delete -force "./src/Makefile_ppc"

    # Run make to generate liblwip4.a
    set osname $tcl_platform(platform)
    if {[string compare -nocase "unix" $osname] == 0 } {
	exec bash -c "cd src;gmake all >& logs"
    } else { # Windows 
	exec bash -c "cd src;make all >& logs"
    }
    
}


