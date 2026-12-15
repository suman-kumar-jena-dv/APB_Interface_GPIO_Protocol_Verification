class aux_agent extends uvm_agent;

  	`uvm_component_utils(aux_agent)
	aux_agt_config aux_agt_cfg;

  	aux_driver drvh;
  	aux_monitor monh;
  	aux_sequencer seqrh;

  	function new(string name="aux_agent", uvm_component parent);
    		super.new(name,parent);
  	endfunction


  	function void build_phase(uvm_phase phase);

    		super.build_phase(phase);

		if(!uvm_config_db #(aux_agt_config)::get(this,"","aux_agt_config",aux_agt_cfg))
			`uvm_fatal("AUX_AGENT","can not get aux agt cfg handle")
		
		uvm_config_db #(aux_agt_config)::set(this,"*","aux_agt_config",aux_agt_cfg);
			
    		monh=aux_monitor::type_id::create("monh",this);	
		if(aux_agt_cfg.is_active==UVM_ACTIVE)
		begin
    			drvh = aux_driver::type_id::create("drvh",this);
    			seqrh= aux_sequencer::type_id::create("seqrh",this);
		end
  	endfunction


  	function void connect_phase(uvm_phase phase);
		if(aux_agt_cfg.is_active==UVM_ACTIVE)
		begin		
    			drvh.seq_item_port.connect(seqrh.seq_item_export);
		end
  	endfunction

endclass

