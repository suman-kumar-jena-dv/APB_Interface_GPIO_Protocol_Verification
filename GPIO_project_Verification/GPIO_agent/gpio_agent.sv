class gpio_agent extends uvm_agent;

  	`uvm_component_utils(gpio_agent)
	gpio_agt_config gpio_agt_cfg;

  	gpio_driver drvh;
  	gpio_monitor monh;
  	gpio_sequencer seqrh;

  	function new(string name="gpio_agent", uvm_component parent);
   		 super.new(name,parent);
  	endfunction


  	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);
		if(!uvm_config_db #(gpio_agt_config)::get(this,"","gpio_agt_config",gpio_agt_cfg))
			`uvm_fatal("GPIO_AGENT","can not get apb agent config handle")

		uvm_config_db #(gpio_agt_config)::set(this,"*","gpio_agt_config",gpio_agt_cfg);

		monh= gpio_monitor::type_id::create("monh",this);
		if(gpio_agt_cfg.is_active==UVM_ACTIVE)
		begin
			drvh= gpio_driver::type_id::create("drvh",this);
			seqrh=gpio_sequencer::type_id::create("seqr",this);
		end
	  endfunction

	function void connect_phase(uvm_phase phase);
		if(gpio_agt_cfg.is_active==UVM_ACTIVE)
		begin
	    		drvh.seq_item_port.connect(seqrh.seq_item_export);
		end
	endfunction

endclass

