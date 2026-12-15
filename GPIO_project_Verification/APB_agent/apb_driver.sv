class apb_driver extends uvm_driver #(apb_xtn);

  	`uvm_component_utils(apb_driver)
	apb_agt_config apb_agt_cfg;

  	virtual apb_if.APB_DRV_MP vif;

  	function new(string name="apb_driver", uvm_component parent);
    		super.new(name,parent);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(apb_agt_config)::get(this,"","apb_agt_config",apb_agt_cfg))
			`uvm_fatal("APB_AGENT","can not get apb agent cfg handle")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=apb_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.presetn<=1'b0;
		repeat(3)
		begin
			@(vif.apb_drv_cb);
			vif.apb_drv_cb.presetn<=1'b1;
		end
	
		forever
			begin
				seq_item_port.get_next_item(req);
				send_to_dut(req);
				seq_item_port.item_done();
			end
	endtask

	task send_to_dut(apb_xtn xtn);
		//setup phase
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.psel<=1'b1;
		vif.apb_drv_cb.penable<=1'b0;
		vif.apb_drv_cb.pwrite<=xtn.pwrite;
		vif.apb_drv_cb.paddr<=xtn.paddr;
		if(xtn.pwrite)
			vif.apb_drv_cb.pwdata<=xtn.pwdata;

		//access phase
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.penable<=1'b1;
		wait(vif.apb_drv_cb.pready);
		if(!xtn.pwrite)
			xtn.prdata<=vif.apb_drv_cb.prdata;

		`uvm_info(get_type_name(),$sformatf("apb driver sent xtn \n %s",xtn.sprint()),UVM_LOW)
		
		//idle phase
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.psel<=1'b0;
		vif.apb_drv_cb.penable<=1'b0;

		
	endtask
		
endclass

