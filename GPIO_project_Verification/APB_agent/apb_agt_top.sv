class apb_agt_top extends uvm_env;

  	`uvm_component_utils(apb_agt_top)

  	apb_agent apb_agt[];
	gpio_env_config gpio_env_cfg;

  	function new(string name="apb_agt_top", uvm_component parent);
    		super.new(name,parent);
  	endfunction


  	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);
		if(!uvm_config_db #(gpio_env_config)::get(this,"","gpio_env_config",gpio_env_cfg))
			`uvm_fatal("apb_agent_top","can not get env config handle")
		
		if(gpio_env_cfg.has_apb_agent)
		apb_agt=new[gpio_env_cfg.no_of_apb_agent];

    		foreach(apb_agt[i])
		begin
			$display("==============================");
                    	//apb_agt[i] = apb_agent::type_id::create($sformatf("apb_agt[%0d]",i),this);

    			uvm_config_db #(apb_agt_config)::set(this,$sformatf("apb_agt[%0d]",i),"apb_agt_config",gpio_env_cfg.apb_agt_cfg[i]);	    		
			$display("++++++++++++++++++++++++++++++++++");			
      			apb_agt[i] = apb_agent::type_id::create($sformatf("apb_agt[%0d]",i),this);
			$display("-------------------------------");
		end
		
	  endfunction

endclass

