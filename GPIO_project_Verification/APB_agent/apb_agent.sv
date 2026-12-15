class apb_agent extends uvm_agent;

	`uvm_component_utils(apb_agent)
	apb_agt_config apb_agt_cfg;

  	apb_driver drvh;
  	apb_monitor monh;
  	apb_sequencer seqrh;

  	function new(string name="apb_agent", uvm_component parent);
    		super.new(name,parent);
  	endfunction


 	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);
      
//	uvm_config_db #(apb_agt_config)::set(this,$sformatf("apb_agt[%0d]",i),"apb_agt_config",gpio_env_cfg.apb_agt_cfg[i]);	
		if(!uvm_config_db #(apb_agt_config)::get(this,"","apb_agt_config",apb_agt_cfg))
		begin
		//$display("///////////////////////////////////");
			`uvm_fatal("APB_AGENT","can not get apb agt config handle")
		end
		uvm_config_db #(apb_agt_config)::set(this,"*","apb_agt_config",apb_agt_cfg);
		
    		monh  = apb_monitor::type_id::create("monh",this);
		if(apb_agt_cfg.is_active==UVM_ACTIVE)
		begin
    			drvh = apb_driver::type_id::create("drvh",this);
    			seqrh = apb_sequencer::type_id::create("seqrh",this);
		end
  	endfunction
                    
  	function void connect_phase(uvm_phase phase);
		if(apb_agt_cfg.is_active==UVM_ACTIVE)
		begin
    			drvh.seq_item_port.connect(seqrh.seq_item_export);
		end
 	endfunction

endclass

