set FLASH_FILE             "H:/WORK/edk_9.2/devkit_systems/V4_devlkit/Mar03/ml403_ppc_emb_ref/mvlinux/zImage.bin" ;# Image file to program the flash with
set FLASH_BASEADDR         0xFF000000              ;# Base address of flash device
set FLASH_PROG_OFFSET      0x00100000              ;# Offset at which the image should be programmed within flash
set FLASH_BUSWIDTH         32                      ;# Device bus width of all flash parts combined
set SCRATCH_BASEADDR       0x00000000              ;# Base address of scratch memory
set SCRATCH_LEN            0x04000000              ;# Length of scratch memory
set XMD_CONNECT            "connect ppc hw -debugdevice cpunr 1" ;# Target Command to connect to XMD
set TARGET_TYPE            "PPC405"                ;# Target processor type
set PROC_INSTANCE          "ppc405_0"              ;# Processor Instance name

