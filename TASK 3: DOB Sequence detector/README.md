DOB Sequence Detector Using SIPO Shift Register

This project implements a Date of Birth (DOB) Sequence Detectorusing Verilog HDL. It detects a predefined birthday sequence from an incoming serial bitstream using a 9-bit Serial-In Parallel-Out (SIPO) shift register.

The DOB used in this project is December 3.

| Month | 12 | 1100 | 4 |
| Day | 3 | 00011 | 5 |
| Combined DOB |  | 1100_00011 | 9 |

Required sequence: 110000011

Design Code Working: 
1. The serial input receives one bit at a time.
2. A 9-bit shift register stores the incoming bits.
3. At every positive clock edge, the register shifts by one position.
4. The latest nine bits are compared with the predefined DOB sequence.
5. If the sequences match, the detection output becomes HIGH for one clock cycle.
6. Otherwise, the detection output remains LOW.

TestBench Working:
1. Generates the clock signal.
2. Initializes and releases the reset signal.
3. Generates 30 pseudo-random input bits using the `$random` system function.
4. Sends the required DOB sequence `110000011` serially.
5. Checks the detection output.
6. Displays a success message when the DOB sequence is detected.

Waveform:
- clk: Clock transitions.
- rst: Reset operation.
- serial_in: Random and DOB serial input bits.
- dob[8:0]: Stored DOB sequence.
- detected: Goes HIGH when the DOB sequence matches.

