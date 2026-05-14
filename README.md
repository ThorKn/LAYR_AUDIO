# LAYR_AUDIO
FPGA Port of a SID Audio chip for the **ULX3S (85K)  Board**.

## Tools
This release of the OS CAD Suite was used:
https://github.com/YosysHQ/oss-cad-suite-build/releases/tag/2026-02-12

Please download, unpack and source.

## Usage
```
cd src
make clean
make
```

A bitstream by the name ```layr_audio.bit``` gets created.

Upload this bitstream to the ULX3S flash mem with fujprog:

https://github.com/kost/fujprog

Download and source the tool.

```
sudo <location of fujprog>/fujprog -j flash layr_audio.bit
```

## PLL.v
**The main clock domain should run at 40MhZ.**

There is a PLL from 25MHz to 10MHz in the code for the ULX3S board.
If you want to use this implementation for another FPGA, you have to modify this.

## Contraint file
See the pins in the constraint file ```ulx3s_v20_contraints.lpf```.
For other boards this must be adapted.

## Origin of the code

https://github.com/CornN64/C64-SID-on-a-FPGA