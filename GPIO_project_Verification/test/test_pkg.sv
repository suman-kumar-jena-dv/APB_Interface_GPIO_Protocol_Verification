package test_pkg;

	import uvm_pkg::*;

	`include "uvm_macros.svh"

 	 // Config
	`include "apb_agt_config.sv"
 	`include "aux_agt_config.sv"
	`include "gpio_agt_config.sv"
	`include "env_config.sv"

	`include "apb_xtn.sv"
  	`include "aux_xtn.sv"
  	`include "gpio_xtn.sv"

  	`include "apb_sequence.sv"
  	`include "aux_sequence.sv"
  	`include "gpio_sequence.sv"


	//apb agent
    	`include "apb_sequencer.sv"
  	`include "apb_driver.sv"
  	`include "apb_monitor.sv"
	`include "apb_agent.sv"
	`include "apb_agt_top.sv"

	//aux agent
  	`include "aux_sequencer.sv"
  	`include "aux_driver.sv"
  	`include "aux_monitor.sv"
	`include "aux_agent.sv"
	`include "aux_agt_top.sv"

	//gpio agent
  	`include "gpio_sequencer.sv"
  	`include "gpio_driver.sv"
  	`include "gpio_monitor.sv"
	`include "gpio_agent.sv"
	`include "gpio_agt_top.sv"

	`include "sb.sv"
  	`include "env.sv"
	`include "test.sv"

endpackage 

