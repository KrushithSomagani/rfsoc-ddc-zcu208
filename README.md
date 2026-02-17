# RFSoC Digital Down Converter (DDC) using ZCU208

## Overview

This project implements a Digital Down Converter (DDC) on the Xilinx Zynq UltraScale+ RFSoC ZCU208 platform using Vivado IP cores and custom logic. The system captures RF signals using the on-chip RF ADC, performs frequency translation using a Direct Digital Synthesizer (DDS) and mixer, and analyzes the output using FFT.

The project demonstrates real-time RF signal acquisition, frequency conversion, and spectral analysis on FPGA hardware.

## Hardware Used

Zynq UltraScale+ RFSoC ZCU208,
RF Signal Generator

## Software Used

Vivado
MATLAB

## Features

RF signal acquisition using on-chip RF ADC

Digital Down Conversion using DDS and mixer

FFT-based frequency detection and spectrum analysis

Peak frequency, magnitude, and phase estimation

Hardware debugging using Integrated Logic Analyzer

## Block Diagrams

see Design folder

## Results

See screenshots folder.

## Known Issues and Notes

- Minor frequency offset observed in FFT output due to sampling and FFT resolution limitations.

- FIFO requires proper write enable synchronization to avoid sample misalignment.

- All the User Defined IP Blocks are defined as per my requirement.

- This project is intended for educational and research purposes.

## Future Improvements

Add decimation stage to improve processing efficiency.

Improve frequency resolution using higher FFT size.

Add automated signal analysis using Python.

## Author

KRUSHITH SOMAGANI
Electronics and Communication Engineering

