# NOEL-V ZCU104 Bring-up Fixes

This repository contains the files modified during successful bring-up and validation of the NOEL-V platform on the AMD/Xilinx ZCU104 board.

## Environment

- GRLIB 2025.2
- Vivado 2024.2
- AMD/Xilinx ZCU104

## Modified Files

### Board Files
- boards/xilinx-zcu104/Makefile.inc
- boards/xilinx-zcu104/xilinx-zcu104.xdc
- boards/xilinx-zcu104/mig.xci
- boards/xilinx-zcu104/mig_cdc.xci
- boards/xilinx-zcu104/axi_64/*
- boards/xilinx-zcu104/axi_128/*

### Design Files
- designs/noelv-xilinx-zcu104/noelvmp.vhd
- designs/noelv-xilinx-zcu104/config.vhd
- designs/noelv-xilinx-zcu104/noelvmp_jtag.xdc
- designs/noelv-xilinx-zcu104/Makefile

The original GRLIB distribution is required. These files are intended to be applied to a standard GRLIB installation.

#Release link
https://github.com/AakarshSingh1707/noelv-zcu104-bringup-fixes/releases/tag/v1.0
