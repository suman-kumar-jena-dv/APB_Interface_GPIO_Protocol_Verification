class aux_driver extends uvm_driver #(aux_xtn);

  	`uvm_component_utils(aux_driver)
	aux_agt_config aux_agt_cfg;

  	virtual aux_if.AUX_DRV_MP vif;

  	function new(string name="aux_driver", uvm_component parent);
    		super.new(name,parent);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(aux_agt_config)::get(this,"","aux_agt_config",aux_agt_cfg))
			`uvm_fatal("AUX_AGENT","can not get aux agent cfg handle")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=aux_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
	forever
		begin
			seq_item_port.get_next_item(req);
			send_to_dut(req);
			seq_item_port.item_done();
		end
	endtask

	task send_to_dut(aux_xtn xtn);
	
		@(vif.aux_drv_cb);	
		vif.aux_drv_cb.aux_in<=xtn.aux_in;
		/*vif.aux_drv_cb.aux_valid <= 1;

		@(vif.aux_drv_cb);
		vif.aux_drv_cb.aux_valid <= 0;*/

		`uvm_info(get_type_name,$sformatf("aux driver sent xtn \n %s",xtn.sprint()),UVM_LOW)			
	endtask

endclass

