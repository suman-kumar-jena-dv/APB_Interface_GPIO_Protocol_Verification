class aux_monitor extends uvm_monitor;

  	`uvm_component_utils(aux_monitor)
	aux_agt_config aux_agt_cfg;

	bit [31:0] ctrl;//this ctrl is useful for deciding which should be going as output either aux_in register value or rgpio_out register value.
	//for this we need to set this ctrl in the test class and get it in the monitor to collect the perticular data.
  	virtual aux_if.AUX_MON_MP vif;

  	uvm_analysis_port #(aux_xtn) aux_ap;

  	function new(string name="aux_monitor", uvm_component parent);
    		super.new(name,parent);
    		aux_ap = new("aux_ap",this);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(aux_agt_config)::get(this,"","aux_agt_config",aux_agt_cfg))
			`uvm_fatal("AUX_MONITOR","can not get aux agt cfg handle")

		//if(!uvm_config_db #(bit)::get(this,"","bit",ctrl))
		//	`uvm_fatal("aux_monitor","can not get ctrl")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=aux_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);

	$display("Entered AUX monitor run_phase");
	forever
		begin
			//if(vif.aux_mon_cb.aux_in != prev_aux_in) begin
			//if (vif.aux_mon_cb.aux_valid)
			if(ctrl==0)
				collect_data();
			else
				@(vif.aux_mon_cb);
		end
		//end
	endtask

	task collect_data();
		aux_xtn data2aux_mon;
		data2aux_mon=aux_xtn::type_id::create("data2aux_mon");
		@(vif.aux_mon_cb);

		data2aux_mon.aux_in=vif.aux_mon_cb.aux_in;

		`uvm_info(get_type_name,$sformatf("aux monitor collected xtn \n %s",data2aux_mon.sprint()),UVM_LOW)		
		aux_ap.write(data2aux_mon);
		@(vif.aux_mon_cb);
	endtask

endclass

