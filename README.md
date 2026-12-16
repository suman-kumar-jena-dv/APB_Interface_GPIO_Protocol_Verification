# APB Interface GPIO — RTL Design and UVM Verification

## Project Overview

This project implements an APB-based GPIO (General Purpose Input/Output) interface and its UVM-based verification environment.

The project focuses on verifying APB transactions and GPIO functionality through a structured SystemVerilog and UVM testbench.

## Project Structure

```text
APB-Interface-GPIO/
│
├── APB_agent/       # APB protocol agent
├── AUX_agent/       # Auxiliary agent
├── GPIO_agent/      # GPIO agent
├── rtl/             # RTL design modules and interfaces
├── sim/             # Simulation scripts and Makefile
├── tb/              # UVM testbench and environment
├── test/            # UVM test cases
│
└── README.md
```

## Design Overview

The project uses the AMBA APB protocol to access and control GPIO functionality.

The verification environment is organized into separate agents for APB, auxiliary signals, and GPIO-related transactions.

## UVM Verification Environment

The testbench is developed using SystemVerilog and UVM.

Key verification components include:

- APB agent
- Auxiliary agent
- GPIO agent
- UVM testbench and environment
- UVM test cases
- Simulation setup and scripts

## Verification Objectives

The verification environment is intended to check:

- APB read and write transactions
- Register access behavior
- GPIO input and output functionality
- Interaction between APB transactions and GPIO signals
- Expected versus actual behavior during simulation

## Tools and Technologies

- Verilog
- SystemVerilog
- Universal Verification Methodology (UVM)
- Synopsys VCS
- QuestaSim 2022.1_2
- Linux command-line environment
- Makefile

## Simulation

The project includes simulation scripts and a Makefile in the `sim/` directory.

The UVM testbench can be compiled and executed using the supported simulator setup.

## Author

**Suman Kumar Jena**

- GitHub: [suman-kumar-jena-dv](https://github.com/suman-kumar-jena-dv)
