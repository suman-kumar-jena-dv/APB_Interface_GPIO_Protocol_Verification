class gpio_monitor extends uvm_monitor;

  	`uvm_component_utils(gpio_monitor)
	gpio_agt_config gpio_agt_cfg;

  	virtual gpio_if.GPIO_MON_MP vif;

  	uvm_analysis_port #(gpio_xtn) gpio_ap;

  	function new(string name="gpio_monitor", uvm_component parent);
    		super.new(name,parent);
    		gpio_ap = new("gpio_ap",this);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(gpio_agt_config)::get(this,"","gpio_agt_config",gpio_agt_cfg))
			`uvm_fatal("GPIO_MONITOR","can not get gpio agt cfg handle")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=gpio_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
	forever
		begin
			collect_data();
		end
	endtask

	task collect_data();
		gpio_xtn data2gpio_mon;
		data2gpio_mon=gpio_xtn::type_id::create("data2gpio_mon");
		@(vif.gpio_mon_cb);
		data2gpio_mon.io_pad=vif.gpio_mon_cb.io_pad;

			`uvm_info(get_type_name,$sformatf("gpio monitor collected xtn \n %s",data2gpio_mon.sprint()),UVM_LOW)
		gpio_ap.write(data2gpio_mon);
		@(vif.gpio_mon_cb);
	endtask
endclass

