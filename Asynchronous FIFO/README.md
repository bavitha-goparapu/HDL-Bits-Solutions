FSM-Based Asynchronous FIFO using Verilog

1. Project Description
Designed a 64-depth, 8-bit asynchronous FIFO using Verilog HDL

2. Implementation and Verification
- Generated repeating data pattern: `00 → 01 → 02 → 03`.
- Verified FIFO FULL and EMPTY conditions.
- Tested three clock configurations:
  - 100 MHz / 100 MHz
  - 100 MHz / 75 MHz
  - 75 MHz / 100 MHz
- Verified 256 successful writes and reads with zero errors.


Result: Successful FIFO read/write operations, correct data ordering, and protection against FIFO overflow and underflow.
