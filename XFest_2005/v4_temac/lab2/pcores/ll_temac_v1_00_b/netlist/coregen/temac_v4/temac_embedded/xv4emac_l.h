/*******************************************************************************
*
*       Project:  Virtex-4 FX Ethernet MAC Wrappers
*
*          Date:  $Date: 2004/09/15 01:45:27 $
*           Tag:  $Name: i+IP+74722 $
*          File:  $RCSfile: xv4emac_l_h.ejava,v $
*           Rev:  $Revision: 1.1.2.1 $
*
*       Company:  Xilinx
*  Contributors:  M. Low, S. Narayanaswamy
*
*    Disclaimer:  XILINX IS PROVIDING THIS DESIGN, CODE, OR
*                 INFORMATION "AS IS" SOLELY FOR USE IN DEVELOPING
*                 PROGRAMS AND SOLUTIONS FOR XILINX DEVICES.  BY
*                 PROVIDING THIS DESIGN, CODE, OR INFORMATION AS
*                 ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE,
*                 APPLICATION OR STANDARD, XILINX IS MAKING NO
*                 REPRESENTATION THAT THIS IMPLEMENTATION IS FREE
*                 FROM ANY CLAIMS OF INFRINGEMENT, AND YOU ARE
*                 RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY
*                 REQUIRE FOR YOUR IMPLEMENTATION.  XILINX
*                 EXPRESSLY DISCLAIMS ANY WARRANTY WHATSOEVER WITH
*                 RESPECT TO THE ADEQUACY OF THE IMPLEMENTATION,
*                 INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
*                 REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE
*                 FROM CLAIMS OF INFRINGEMENT, IMPLIED WARRANTIES
*                 OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
*                 PURPOSE.
*
*                 (c) Copyright 2004 Xilinx, Inc.
*                 All rights reserved.
*
*******************************************************************************/
/*
*
*  xv4emac_l.h
*
*  Author: Satish.Narayanaswamy, Mary Low
*          Xilinx - Embedded Networking System Engineering Group
*
* This header file contains identifiers and low-level driver functions (or
* macros) that can be used to access the host interface of the Virtex-4 FX
* Tri-Mode Ethernet MAC through the DCR bus. The host interface is used to
* access and configure the Ethernet MAC registers, the address filter registers
* and the MIIM management registers; it is also used to access the accumulated
* statistics from the optional statistics unit implemented in the fabric.
*
*******************************************************************************/

#ifndef XV4EMAC_L_H /* prevent circular inclusions */
#define XV4EMAC_L_H /* by using protection macros */

/***************************** Include Files **********************************/

#include "xbasic_types.h"

/************************** Constant Definitions ******************************/

/*
 * Address definitions
 */
#define XV4EMAC_DATA_REG_MSW_OFFSET     (0x000)
#define XV4EMAC_DATA_REG_LSW_OFFSET     (0x001)
#define XV4EMAC_CNTL_REG_OFFSET         (0x002)
#define XV4EMAC_RDY_STATUS_OFFSET       (0x003)

/*
 * DCR Ready Status Register masks for EMAC0 and EMAC1
 */
/* EMAC 1 */
#define XV4EMAC_DCR_RDYSTAT_CONFIG1_WRITE_MASK 0x4000
#define XV4EMAC_DCR_RDYSTAT_CONFIG1_READ_MASK 0x2000
#define XV4EMAC_DCR_RDYSTAT_AF1_WRITE_MASK 0x1000
#define XV4EMAC_DCR_RDYSTAT_AF1_READ_MASK 0x0800
#define XV4EMAC_DCR_RDYSTAT_MIIM1_WRITE_MASK 0x0400
#define XV4EMAC_DCR_RDYSTAT_MIIM1_READ_MASK 0x0200
#define XV4EMAC_DCR_RDYSTAT_STATS1_READ_MASK 0x0100
/* EMAC 0 */
#define XV4EMAC_DCR_RDYSTAT_CONFIG0_WRITE_MASK 0x0040
#define XV4EMAC_DCR_RDYSTAT_CONFIG0_READ_MASK 0x0020
#define XV4EMAC_DCR_RDYSTAT_AF0_WRITE_MASK 0x0010
#define XV4EMAC_DCR_RDYSTAT_AF0_READ_MASK 0x0008
#define XV4EMAC_DCR_RDYSTAT_MIIM0_WRITE_MASK 0x0004
#define XV4EMAC_DCR_RDYSTAT_MIIM0_READ_MASK 0x0002
#define XV4EMAC_DCR_RDYSTAT_STATS0_READ_MASK 0x0001

/*
 * DCR control register CntlReg masks
 */
#define XV4EMAC_DCR_CNTLREG_WRITE_ENABLE_MASK 0x8000 /* Write enable */
#define XV4EMAC_DCR_CNTLREG_EMAC1SEL_MASK 0x0400     /* EMAC0 or EMAC1 */
#define XV4EMAC_DCR_CNTLREG_ADDRESSCODE_MASK 0x3ff   /* 10 bit address code */

/*
 * Multicast Address Register Read Mask
 */
#define XV4EMAC_MULTADDR_RNW_MASK_REG0 0x00800000
#define XV4EMAC_MULTADDR_RNW_MASK_REG1 0x00810000
#define XV4EMAC_MULTADDR_RNW_MASK_REG2 0x00820000
#define XV4EMAC_MULTADDR_RNW_MASK_REG3 0x00830000

/*
 * Ethernet MAC Registers
 */
#define XV4EMAC_E0_RXCONFIGW0 0x200  /* Receiver configuration word 0 */
#define XV4EMAC_E0_RXCONFIGW1 0x240  /* Receiver configuration word 1 */
#define XV4EMAC_E0_TXCONFIG 0x280    /* Transmitter configuration */
#define XV4EMAC_E0_FLOWCONTROL 0x2C0 /* Flow control configuration */
#define XV4EMAC_E0_EMACCONFIG 0x300  /* Emac configuration */
#define XV4EMAC_E0_RGMIISGMII 0x320  /* RGMII/SGMII status */
#define XV4EMAC_E0_MGMTCONFIG 0x340  /* Management configuration */

/*
 * Address Filter Registers
 */
#define XV4EMAC_E0_UNICASTADDRW0 0x380       /* Unicast Address [31:0] */
#define XV4EMAC_E0_UNICASTADDRW1 0x384       /* Unicast Address [47:32] */
#define XV4EMAC_E0_ADDRTABLECONFIGW0 0x388   /* Multicast Address [31:0] */
#define XV4EMAC_E0_ADDRTABLECONFIGW1 0x38C   /* {00000000}, RNW, MULTADDR Reg[3:0], Multicat Address [47:32] */
#define XV4EMAC_E0_GENCONFIG 0x390           /* Promiscuous Mode, {31'b0} */

/*
 * Interrupt Registers
 */
#define XV4EMAC_IRSTATUS 0x3A0       /* Interrupt Request status */
#define XV4EMAC_IRENABLE 0x3A4       /* Interrupt Request enable */

/*
 * MIIM Registers
 */
#define XV4EMAC_MIIMWRDATA 0x3b0     /* MIIM write data */
#define XV4EMAC_MIIMCNTL 0x3b4       /* Decode address for MIIM address output */

/*
 * PCS Registers
 */
#define XV4EMAC_PCS_CTRL_REG 0x0
#define XV4EMAC_PCS_STATUS_REG 0x1
#define XV4EMAC_PCS_PHY_ID1 0x2
#define XV4EMAC_PCS_PHY_ID2 0x3
#define XV4EMAC_PCS_AN_ADV_REG 0x4
#define XV4EMAC_PCS_AN_LINK_PART_REG 0x5
#define XV4EMAC_PCS_AN_EXP_REG 0x6
#define XV4EMAC_PCS_AN_NP_TX_REG 0x7
#define XV4EMAC_PCS_AN_NP_RX_REG 0x8
#define XV4EMAC_PCS_EXT_STATUS_REG 0xF
#define XV4EMAC_PCS_AN_INT_REG 0x10

/*
 * PCS Registers - Control Register 0 Mask
 */
#define XV4EMAC_PCS_CTRL_RESET_MASK 0x8000
#define XV4EMAC_PCS_CTRL_LOOPBACK_MASK 0x4000
#define XV4EMAC_PCS_CTRL_SPEEDSEL_LSB_MASK 0x2000
#define XV4EMAC_PCS_CTRL_AUTONEG_ENABLE_MASK 0x1000
#define XV4EMAC_PCS_CTRL_POWERDOWN_MASK 0x0800
#define XV4EMAC_PCS_CTRL_ISOLATE_MASK 0x0400
#define XV4EMAC_PCS_CTRL_AUTONEG_RESTART_MASK 0x0200
#define XV4EMAC_PCS_CTRL_DUPLEX_MASK 0x0100
#define XV4EMAC_PCS_CTRL_COLL_TEST_MASK 0x0080
#define XV4EMAC_PCS_CTRL_SPEEDSEL_MSB_MASK 0x0040

/*
 * MDIO Configuration Word Register
 */
#define XV4EMAC_MDIO_ENABLE_MASK  0x20  /* enable MII bit */
#define XV4EMAC_MDIO_CLOCK_DIV_MASK 0x1F /* clock divide bits */
#define XV4EMAC_MDIO_CLOCK_DIV_100MHz  0x14    /* 100 MHz host clock */

/***************** Macros (Inline Functions) Definitions ***********************/
/* necessary for pre-processor */
#define stringify(s)    tostring(s)
#define tostring(s)     #s

#define mtdcr(rn, v)    __asm__ __volatile__(\
                          "mtdcr " stringify(rn) ",%0\n"\
                          : : "r" (v)\
                        )

#define mfdcr(rn)       ({unsigned int rval; \
                          __asm__ __volatile__(\
                            "mfdcr %0," stringify(rn) "\n"\
                            : "=r" (rval)\
                          );\
                          rval;\
                        })

/*
 * Macro for reading the accumulated statistics register from the optional
 * statistics unit implemented in the fabric
 */
#define XV4Emac_mReadStatsReg(BaseAddress, EmacNum, RegOffset, stats_msw, stats_lsw) ({ \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
                 ((EmacNum) << 10) | (RegOffset)); \
          while ( !(mfdcr((BaseAddress) + XV4EMAC_RDY_STATUS_OFFSET )  \
                    & (XV4EMAC_DCR_RDYSTAT_STATS0_READ_MASK << (8*(EmacNum))))); \
          *(stats_lsw) = mfdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET); \
          *(stats_msw) = mfdcr((BaseAddress) + XV4EMAC_DATA_REG_MSW_OFFSET); })

/*
 * Macro for reading the address filter register
 */
#define XV4Emac_mReadAFReg(BaseAddress, EmacNum, RegOffset) ({ \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
                 (EmacNum << 10) | (RegOffset)); \
          while ( !(mfdcr(BaseAddress + XV4EMAC_RDY_STATUS_OFFSET )  \
                    & (XV4EMAC_DCR_RDYSTAT_AF0_READ_MASK << (8*(EmacNum))))); \
          mfdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET) ; })

/*
 * Macro for reading the multicast address from the registers in the Multicast
 * Address Table
 */
#define XV4Emac_mReadAFMultAddrReg(BaseAddress, EmacNum, RegOffset, MultAddrReg, mult_addr_msw, mult_addr_lsw) ({ \
          mtdcr((BaseAddress) + XGP_HIF_DATA_REG_LSW_OFFSET, MultAddrReg ); \
          mtdcr((BaseAddress) + XGP_HIF_CNTL_REG_OFFSET, \
                 XGP_DCR_CNTLREG_WRITE_ENABLE_MASK | (EmacNum << 10) | RegOffset); \
          while ( !(mfdcr(BaseAddress + XGP_HIF_RDY_STATUS_OFFSET )  \
                    & (XGP_DCR_RDYSTAT_AF0_READ_MASK << (8*EmacNum)))); \
          *mult_addr_lsw = mfdcr((BaseAddress) + XGP_HIF_DATA_REG_LSW_OFFSET); \
          *mult_addr_msw = mfdcr((BaseAddress) + XGP_HIF_DATA_REG_MSW_OFFSET); })

/*
 * Macro for reading the configuration register
 */
#define XV4Emac_mReadConfigReg(BaseAddress, EmacNum, RegOffset) ({ \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
                 (EmacNum << 10) | (RegOffset)); \
          while ( !(mfdcr(BaseAddress + XV4EMAC_RDY_STATUS_OFFSET )  \
                    & (XV4EMAC_DCR_RDYSTAT_CONFIG0_READ_MASK << (8*(EmacNum))))); \
          mfdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET) ; })

/*
 * Macro for writing to the address filter register
 */
#define XV4Emac_mWriteAFReg(BaseAddress, EmacNum, RegOffset, Data) \
            mtdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET, (Data)); \
            mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
             XV4EMAC_DCR_CNTLREG_WRITE_ENABLE_MASK | (EmacNum <<10)|(RegOffset) );\
          while ( !(mfdcr((BaseAddress) + XV4EMAC_RDY_STATUS_OFFSET )  \
                        & XV4EMAC_DCR_RDYSTAT_AF0_WRITE_MASK ))

/*
 * Macro for writing to the configuration register
 */
#define XV4Emac_mWriteConfigReg(BaseAddress, EmacNum, RegOffset, Data) \
            mtdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET, (Data)); \
            mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
             XV4EMAC_DCR_CNTLREG_WRITE_ENABLE_MASK | (EmacNum <<10) | (RegOffset));\
          while ( !(mfdcr((BaseAddress) + XV4EMAC_RDY_STATUS_OFFSET )  \
                        & XV4EMAC_DCR_RDYSTAT_CONFIG0_WRITE_MASK ))
/*
 * Macro for writing to the PCS register through MDIO
 */
#define XV4Emac_mSetPcsReg(BaseAddress, EmacNum, PhyNum, Phyreg, Data) \
          mtdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET, (Data)); \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, \
                XV4EMAC_DCR_CNTLREG_WRITE_ENABLE_MASK | XV4EMAC_MIIMWRDATA ); \
          mtdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET, \
             ((PhyNum << 5) | (Phyreg))); \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET,  \
            XV4EMAC_DCR_CNTLREG_WRITE_ENABLE_MASK |  \
            ((EmacNum) << 10) | XV4EMAC_MIIMCNTL );   \
          while ( !(mfdcr((BaseAddress) + XV4EMAC_RDY_STATUS_OFFSET )  \
                        & XV4EMAC_DCR_RDYSTAT_MIIM0_WRITE_MASK)); \

/*
 * Macro for reading the PCS register through MDIO
 */
#define XV4Emac_mGetPcsReg(BaseAddress, EmacNum, PhyNum, Phyreg) ({ \
          mtdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET,  \
             ((PhyNum << 5) | (Phyreg))); \
          mtdcr((BaseAddress) + XV4EMAC_CNTL_REG_OFFSET, XV4EMAC_MIIMCNTL ); \
          while ( !(mfdcr((BaseAddress) + XV4EMAC_RDY_STATUS_OFFSET )  \
                        & XV4EMAC_DCR_RDYSTAT_MIIM0_READ_MASK)); \
          mfdcr((BaseAddress) + XV4EMAC_DATA_REG_LSW_OFFSET ) ; })

/*
 * Macro for reading a register in general
 */
#define XV4Emac_mReadReg(BaseAddress, RegOffset) \
            mfdcr((BaseAddress) + (RegOffset))

/*
 * Macro for writing to a register in general
 */
#define XV4Emac_mWriteReg(BaseAddress, RegOffset, Data) \
            mtdcr((BaseAddress) + (RegOffset), (Data))

#endif

