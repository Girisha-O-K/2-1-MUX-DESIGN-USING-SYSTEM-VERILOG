# Design and Verification of Multiplexer using SystemVerilog

## Overview
This project implements the design and verification of a multiplexer using SystemVerilog.  
Along with the multiplexer design (DUT), a structured testbench architecture is developed using separate components such as input driver, output monitor, and environment to verify correct functionality.

The modular testbench approach improves readability, reusability, and scalability of the verification process.

---

## Objectives
- To design a multiplexer using SystemVerilog
- To develop a structured testbench architecture
- To verify multiplexer functionality using directed test cases
- To understand modular verification concepts in SystemVerilog

---

## Design Description
The multiplexer is a combinational digital circuit that selects one input from multiple inputs based on select lines.  
The output reflects the selected input according to the binary value of the select signals.

The design is implemented as a synthesizable SystemVerilog module.

---

## Testbench Architecture
The verification environment is divided into the following components:

### Design (DUT)
- Contains the multiplexer implementation
- Receives inputs and select signals from the testbench
- Produces the output to be verified

### Input Block (Driver)
- Generates input data and select signals
- Drives stimulus to the DUT
- Applies different combinations of inputs and select values

### Output Block (Monitor)
- Observes the output of the DUT
- Captures response corresponding to applied inputs
- Sends observed results for checking

### Environment
- Integrates all testbench components
- Controls the flow of stimulus and monitoring
- Ensures synchronization between input and output blocks

### Test
- Initiates the verification process
- Applies multiple test scenarios
- Confirms correct behavior of the multiplexer

---

## Verification Methodology
- Directed test cases are used to verify all select line combinations
- Outputs are monitored and compared with expected values
- Simulation waveforms are analyzed to ensure correct data selection
- Functional correctness is validated through repeated test execution

---

## Tools and Technologies
- Language: SystemVerilog
- Simulation Tools: ModelSim, Vivado, or EDA Playground
- Design Type: Combinational Logic

