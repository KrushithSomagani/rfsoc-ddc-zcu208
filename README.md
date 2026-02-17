# RFSoC Digital Down Converter (DDC) using ZCU208

## Overview

This project implements a Digital Down Converter (DDC) on Xilinx Zynq UltraScale+ RFSoC ZCU208.

The system captures RF input using RF ADC and performs frequency translation using DDS and mixer.

FFT is used to analyze the signal spectrum.

## Hardware Used

Zynq UltraScale+ RFSoC ZCU208
RF Signal Generator

## Software Used

Vivado
MATLAB

## Features

RF signal acquisition
Digital down conversion
FFT analysis
Frequency detection

## Block Diagrams

see Design folder

## Results

See screenshots folder.

## Known Issues and Notes

- Minor frequency offset observed in FFT output due to sampling and FFT resolution limitations.

- FIFO requires proper write enable synchronization to avoid sample misalignment.

- All the User Defined IP Blocks are defined as per my requirement.

- This project is intended for educational and research purposes.


## Author

KRUSHITH SOMAGANI
