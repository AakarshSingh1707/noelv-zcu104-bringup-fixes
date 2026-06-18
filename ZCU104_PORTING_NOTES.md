# ZCU104 Bring-up Notes

## Objective

Bring up and validate the NOEL-V platform on the AMD/Xilinx ZCU104 board using Vivado 2024.2.

## Observed Issue

The design completed implementation successfully, however the generated system clock was not operational and the NOEL-V platform did not boot correctly on hardware.

## Investigation

Clock generation, MMCM lock status, reset propagation, timing constraints, and board-specific configuration were analyzed during hardware bring-up.

## Resolution

Board-specific clock configuration and associated design files were updated and validated on hardware.

The modified files included:

- xilinx-zcu104.xdc
- Makefile.inc
- noelvmp.vhd
- config.vhd
- noelvmp_jtag.xdc
- MIG configuration files
- Makefile

## Result

Successful hardware operation and NOEL-V bring-up on the AMD/Xilinx ZCU104 platform using Vivado 2024.2.

A demonstration video of the working hardware setup will be added separately.
