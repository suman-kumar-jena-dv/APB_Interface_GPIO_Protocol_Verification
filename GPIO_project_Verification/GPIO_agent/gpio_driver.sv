class gpio_driver extends uvm_driver #(gpio_xtn);

  	`uvm_component_utils(gpio_driver)
	gpio_agt_config gpio_agt_cfg;

  	virtual gpio_if.GPIO_DRV_MP vif;

  	function new(string name="gpio_driver", uvm_component parent);
    		super.new(name,parent);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(gpio_agt_config)::get(this,"","gpio_agt_config",gpio_agt_cfg))
			`uvm_fatal("GPIO_AGENT","can not get gpio agent cfg handle")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=gpio_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
	forever
		begin
			seq_item_port.get_next_item(req);
			send_to_dut(req);
			seq_item_port.item_done();
		end
	endtask

	task send_to_dut(gpio_xtn xtn3);
		@(vif.gpio_drv_cb);
		vif.gpio_drv_cb.io_pad<=xtn3.io_pad;
		
		`uvm_info(get_type_name(),$sformatf("gpio driver sent xtn \n %s",xtn3.sprint()),UVM_LOW)		
	endtask
endclass

