# week2-ripple-carry-adder-decoder
Week 2 HDL project implementing a 4-bit Ripple Carry Adder and a 3-to-8 Priority Decoder using Verilog HDL with testbench verification.
# Week 2: 4-Bit Ripple Carry Adder & 3-to-8 Decoder

## Objective
To design and verify a 4-bit Ripple Carry Adder using structural Verilog and a 3-to-8 Decoder using behavioral Verilog.

## Modules Implemented

### 1. 4-Bit Ripple Carry Adder
- Built using four 1-bit Full Adder modules.
- Uses structural modeling and module instantiation.
- Supports carry propagation between stages.

### 2. 3-to-8 Decoder
- Implemented using behavioral modeling.
- Uses an enable input and case statement.
- Activates one output line based on the 3-bit input.

## Verification
The testbench verified:
- 512 Ripple Carry Adder combinations.
- 16 Decoder combinations.
- All test cases passed with zero errors.

## Simulation
Simulator: Icarus Verilog  
Waveform: `week2_waveform_overall.png`

## Files
- `design.sv` - Verilog design modules.
- `testbench.sv` - Testbench for verification.
- `week2_waveform_overall.png` - Simulation waveform.
