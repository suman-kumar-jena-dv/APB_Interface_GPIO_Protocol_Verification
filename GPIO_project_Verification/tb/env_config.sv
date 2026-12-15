class gpio_env_config extends uvm_object;

  	`uvm_object_utils(gpio_env_config)

  	bit has_apb_agent=1;
	bit has_aux_agent=1;
	bit has_gpio_agent=1;
	bit has_scoreboard=1;
	int no_of_apb_agent=1;
	int no_of_aux_agent=1;
	int no_of_gpio_agent=1;

	apb_agt_config apb_agt_cfg[];
	aux_agt_config aux_agt_cfg[];
	gpio_agt_config gpio_agt_cfg[];

	function new(string name = "gpio_env_config");
  		super.new(name);
	endfunction 

endclass


