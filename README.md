# Round-Robin-Bus-Arbiter-FPGA

# Round Robin Bus Arbiter using Verilog HDL and FPGA

## Project Overview

This project implements a 4-requester Round Robin Bus Arbiter using Verilog HDL. The arbiter manages access to a shared bus among four requesters using mask-based priority logic.

It uses grant-holding logic to maintain the current grant while the selected requester keeps its request active. Once the current request is released, arbitration proceeds according to the updated priority mask.

The design was simulated using Xilinx Vivado and includes FPGA pin constraints for the BASYS 3 development board.

## Features

- Four independent request inputs (req0, req1, req2, req3).
- Four corresponding grant outputs (gnt0, gnt1, gnt2, gnt3).
- Mask-based priority arbitration.
- Grant-holding mechanism.
- Priority rotation after the current requester releases its request.
- Synchronous reset.
- Behavioral simulation using a Verilog testbench.

## Design Architecture

The arbiter consists of:

1. **Request Inputs:** Receive access requests from four different requesters.
2. **Priority Logic:** Uses mask registers to determine the arbitration priority.
3. **Grant Logic:** Selects one requester based on the active requests and current priority.
4. **Grant-Holding Logic:** Maintains the selected grant while its request remains active.
5. **Mask Registers:** Store the encoded grant to update the priority for subsequent arbitration.


## Simulation and Verification

The design was verified through behavioral simulation in Xilinx Vivado.

The testbench checks eight request combinations:

| Request | Expected Grant |
|:---:|:---:|
| 0001 | 0001 |
| 0010 | 0010 |
| 0100 | 0100 |
| 1000 | 1000 |
| 0011 | 0010 |
| 0101 | 0100 |
| 1010 | 0010 |
| 1001 | 1000 |

Additional verification includes:

- Grant retention while the selected request remains active.
- Priority rotation when the current requester releases its request.
- Clearing of grants when no requests are active.
- Reset operation.

All the above testbench checks passed in behavioral simulation.

## FPGA Target

- FPGA Board: Digilent BASYS 3
- Design Language: Verilog HDL
- Simulation Tool: Xilinx Vivado
- Clock Frequency: 100 MHz
- Constraint File: Roundrobin.xdc

## How to Run the Project

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add `RTL/arbiter.v` as a design source.
4. Add `Testbench/top.v` as a simulation source.
5. Add `Constraints/Roundrobin.xdc` as a constraint file when targeting BASYS 3.
6. Set `top` as the simulation top module.
7. Run Behavioral Simulation.
8. Observe the request and grant signals in the waveform.

For FPGA implementation, set `arbiter` as the synthesis top module.

## Future Improvements

- Extend the arbiter to support more requesters.
- Perform additional verification for different request sequences.
- Complete FPGA synthesis and hardware testing on BASYS 3.

## Author

Vallari Bhoyar

Electronics and Communication Engineering
