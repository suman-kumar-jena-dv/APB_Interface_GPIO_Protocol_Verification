class gpio_agt_top extends uvm_env;

  	`uvm_component_utils(gpio_agt_top)

  	gpio_agent gpio_agt[];
	gpio_env_config gpio_env_cfg;

  	function new(string name="gpio_agt_top", uvm_component parent);
    		super.new(name,parent);
  	endfunction


  	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);
		if(!uvm_config_db #(gpio_env_config)::get(this,"","gpio_env_config",gpio_env_cfg))
			`uvm_fatal("GPIO_AGENT_TOP","can not get env config handle")

		if(gpio_env_cfg.has_gpio_agent)
		begin
			gpio_agt=new[gpio_env_cfg.no_of_gpio_agent];
	    		foreach(gpio_agt[i])
			begin
				uvm_config_db #(gpio_agt_config)::set(this,$sformatf("gpio_agt[%0d]",i),"gpio_agt_config",gpio_env_cfg.gpio_agt_cfg[i]);
			
      				gpio_agt[i] =gpio_agent::type_id::create($sformatf("gpio_agt[%0d]",i),this);
			end
		end
  	endfunction

endclass

