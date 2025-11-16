# Digital Systems and VHDL Portfolio

This repository contains a structured portfolio of digital hardware designs created using VHDL. The projects demonstrate practical understanding of combinational and sequential logic, synchronous state machines, counters, timers, and hardware level control systems. All modules are simulation ready, synthesizable, and organized with clear testbenches, scripts, and reports.

## Skills Demonstrated

* VHDL design for combinational and sequential logic
* Finite state machine modeling and implementation
* Timing analysis and synchronous system behavior
* FPGA compatible synthesis and toolchain workflows
* Testbench creation and waveform driven verification
* Structured hardware modularization and signal discipline
* Use of ModelSim, ISE, and automated simulation scripts
* Clear separation of design, testing, and synthesis artifacts

## Project Overview

### combination-lock

A hardware implemented digital lock using a finite state machine. Includes VHDL module, testbench, and full synthesis reports. Demonstrates signal synchronization, input parsing, and secure state transitions.

### sensor-and-timer

VHDL modules for a digital sensor interface and a cycle based timer. Highlights synchronous counters, enable logic, and timing control suitable for embedded or FPGA based measurement systems.

### trapplyse-processor

Implements core logic for a pattern processing component with corresponding testbench and synthesis scripts. Focuses on state transitions, branching logic, and verification driven development.

### counters-and-stopwatch

Multiple counter designs including single step counters, multi digit counters, and a fully functional stopwatch implementation. Demonstrates clock division, accumulator behavior, and cascading counter structures.

### count-ones

A combinational logic module that counts the number of active bits in an input vector. Includes testbench and demonstrates arithmetic at the hardware level.

### secure-state-systems

Implementation of small security oriented state machines such as "kassaskap" (safe lock) with structured transitions, incorrect attempt detection, and predictable synchronous behavior.

## How to Run Simulations

ModelSim can be used to compile and run all modules:

```tcl
vsim -do first_time.do
```

To re-run simulations:

```tcl
vsim -do rerun.do
```