class aux_agt_top extends uvm_env;

  	`uvm_component_utils(aux_agt_top)
	gpio_env_config gpio_env_cfg;

  	aux_agent aux_agt[];

  	function new(string name="aux_agt_top", uvm_component parent);
    		super.new(name,parent);
  	endfunction


  	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);
		if(!uvm_config_db #(gpio_env_config)::get(this,"","gpio_env_config",gpio_env_cfg))
			`uvm_fatal("AUX_AGT_TOP","can not get env config hadle")

		if(gpio_env_cfg.has_aux_agent)
		begin
			aux_agt=new[gpio_env_cfg.no_of_aux_agent];
    			foreach(aux_agt[i])
			begin
    				uvm_config_db #(aux_agt_config)::set(this,$sformatf("aux_agt[%0d]",i),"aux_agt_config",gpio_env_cfg.aux_agt_cfg[i]);	    		
				
      				aux_agt[i] = aux_agent::type_id::create($sformatf("aux_agt[%0d]",i),this);
			end
		end

  	endfunction

endclass

