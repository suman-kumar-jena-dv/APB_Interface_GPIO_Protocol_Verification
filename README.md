# AXI4-to-APB4 Bridge — RTL Design and UVM Verification

## Project Overview

This project implements an AXI4-to-APB4 Bridge that connects a high-performance AXI4 interface to low-bandwidth APB4 peripherals.

The project includes RTL design, simulation testbenches, and a UVM-based verification environment to verify the bridge functionality and protocol transactions.

## Architecture
- AXI4 Master: 1
- AXI4: Slave interface
- APB4: Master interface
- Address Width: 32 bits
- Data Width: 32 bits
- ID Width: 4 bits
- Length Width: 4 bits
- APB Slaves: 10

## Project Structure

AXI4-to-APB4-Bridge/
│
├── AXI4_2_APB4_Design/
│   ├── rtl/       # RTL design modules
│   ├── tb/        # Verilog testbenches
│   ├── sim/       # Simulation files and Makefile
│   └── synth/     # Synthesis scripts
│
├── AXI4_2_APB4_Verification/
│   ├── Master_agent/  # AXI4 UVM master agent
│   ├── Slave_agent/   # APB4 UVM slave agents
│   ├── rtl/           # Interfaces and RTL modules
│   ├── tb/            # UVM environment and scoreboard
│   ├── test/          # UVM test and test package
│   └── sim/           # Simulation Makefile
│
└── README.md
```

## RTL Design

The design implements the following blocks:

- AXI4 slave interface
- APB4 master interface
- APB access arbiter
- APB address calculator
- APB slave selector
- Control and Status Registers (CSR)
- FIFO and SRAM modules
- Synchronization logic

## UVM Verification

The verification environment includes:

- AXI4 master agent
- APB4 slave agents
- UVM driver, monitor, sequencer and sequences
- UVM environment and configuration
- Scoreboard for transaction checking
- Subscriber for functional coverage

The environment is configured with one AXI4 master agent and ten APB4 slave agents.

## Key Verification Areas

- AXI4-to-APB4 transaction handling
- Read and write transactions
- Address decoding and APB slave selection
- Data transfer checking
- APB error response handling
- Transaction-level checking using the scoreboard

## Tools and Technologies

- Verilog
- SystemVerilog
- Universal Verification Methodology (UVM)
- QuestaSim / Synopsys VCS (where supported by the simulation setup)
- Linux command-line environment
- Makefile and Tcl scripts

## Repository Contents

This repository contains both the RTL design implementation and the UVM verification environment, including source files, testbenches, simulation scripts and synthesis scripts.

## Author

**Suman Kumar Jena**

- GitHub: [suman-kumar-jena-dv](https://github.com/suman-kumar-jena-dv)
