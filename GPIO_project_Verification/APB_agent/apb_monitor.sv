class apb_monitor extends uvm_monitor;

  	`uvm_component_utils(apb_monitor)
	apb_agt_config apb_agt_cfg;

  	virtual apb_if.APB_MON_MP vif;

  	uvm_analysis_port #(apb_xtn) apb_ap;

  	function new(string name="apb_monitor", uvm_component parent);
    		super.new(name,parent);
    		apb_ap = new("apb_ap",this);
  	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(apb_agt_config)::get(this,"","apb_agt_config",apb_agt_cfg))
			`uvm_fatal("APB_MONITOR","can not get apb agt cfg handle")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=apb_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
	forever
		begin
			collect_data();
		end
	endtask

	task collect_data();
		apb_xtn data2send;
		data2send=apb_xtn::type_id::create("data2send");
		@(vif.apb_mon_cb);
		wait(vif.apb_mon_cb.penable && vif.apb_mon_cb.pready);

		data2send.presetn=vif.apb_mon_cb.presetn;
		data2send.psel=vif.apb_mon_cb.psel;
		data2send.pwrite=vif.apb_mon_cb.pwrite;
		data2send.penable=vif.apb_mon_cb.penable;
		data2send.paddr=vif.apb_mon_cb.paddr;
		data2send.pready=vif.apb_mon_cb.pready;
		if(vif.apb_mon_cb.pwrite)
			//data2send.paddr=vif.apb_mon_cb.paddr;
			data2send.pwdata=vif.apb_mon_cb.pwdata;

		//sample all the register data
		//rgpio_in address 0x00
		if(vif.apb_mon_cb.paddr==32'h00 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_in=vif.apb_mon_cb.prdata;
		//rgpio_out address 0x04
		if(vif.apb_mon_cb.paddr==32'h04 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_out=vif.apb_mon_cb.prdata;
		//rgpio_oe address 0x08
		if(vif.apb_mon_cb.paddr==32'h08 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_oe=vif.apb_mon_cb.prdata;
		//rgpio_INTE address 0x0C
		if(vif.apb_mon_cb.paddr==32'h0C && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_inte=vif.apb_mon_cb.prdata;
		//rgpio_PTRIG address 0x10
		if(vif.apb_mon_cb.paddr=='h10 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_ptrig=vif.apb_mon_cb.prdata;
		//rgpio_aux address 0x14
		if(vif.apb_mon_cb.paddr==32'h14 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_aux=vif.apb_mon_cb.prdata;
		//rgpio_ctrl address 0x18
		if(vif.apb_mon_cb.paddr==32'h18 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_ctrl=vif.apb_mon_cb.prdata;
		//rgpio_ints address 0x1C
		if(vif.apb_mon_cb.paddr==32'h1C && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_ints=vif.apb_mon_cb.prdata;
		//rgpio_eclk address 0x20
		if(vif.apb_mon_cb.paddr==32'h20 && !vif.apb_mon_cb.pwrite)
			data2send.rgpio_eclk=vif.apb_mon_cb.prdata;
		//rgpio_in address 0x24
		if(vif.apb_mon_cb.paddr==32'h24 && !vif.apb_mon_cb.pwrite)
                        data2send.rgpio_nec=vif.apb_mon_cb.prdata;
		  //rgpio_ctrl_inte address 0x18
                if(vif.apb_mon_cb.paddr==32'h18 && !vif.apb_mon_cb.pwrite)
                        data2send.rgpio_inte=vif.apb_mon_cb.prdata[0];
		  //rgpio_ctrl_ints address 0x18
                if(vif.apb_mon_cb.paddr==32'h24 && !vif.apb_mon_cb.pwrite)
                        data2send.rgpio_ints=vif.apb_mon_cb.prdata[1];


		
		`uvm_info(get_type_name(),$sformatf("apb monitor collect xtn \n %s",data2send.sprint),UVM_LOW)
		
		apb_ap.write(data2send);
		@(vif.apb_mon_cb);
	endtask	

endclass

