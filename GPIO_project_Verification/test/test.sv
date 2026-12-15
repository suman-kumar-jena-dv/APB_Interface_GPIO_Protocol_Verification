class gpio_base_test extends uvm_test;

	  `uvm_component_utils(gpio_base_test)

	gpio_env_config gpio_env_cfg;

	apb_agt_config apb_agt_cfg[];
	aux_agt_config aux_agt_cfg[];
	gpio_agt_config gpio_agt_cfg[];

	//bit has_v_sequencer = 1;
  	bit has_apb_agent = 1;
	bit has_aux_agent=1;
	bit has_gpio_agent=1;
 	bit has_scoreboard = 1;
	
	int no_of_apb_agent=1;
	int no_of_aux_agent=1;
	int no_of_gpio_agent=1;

  	gpio_env gpio_envh;

	function new(string name = "gpio_base_test", uvm_component parent);
 		 super.new(name, parent);
	endfunction : new

	function void build_phase(uvm_phase phase);
 		 super.build_phase(phase);
  		gpio_env_cfg = gpio_env_config::type_id::create("gpio_env_cfg");
		if(has_apb_agent)
		begin
			apb_agt_cfg=new[no_of_apb_agent];
  			foreach (apb_agt_cfg[i]) 
			begin
    				apb_agt_cfg[i] = apb_agt_config::type_id::create($sformatf("apb_agt_cfg[%0d]", i));
				apb_agt_cfg[i].is_active = UVM_ACTIVE;	
    				if (!uvm_config_db #(virtual apb_if)::get(this,"","apb_if", apb_agt_cfg[i].vif))
      					`uvm_fatal("TEST", "can not grt virtual apb interface handle in the test class")
    				//uvm_config_db #(apb_agt_config)::set(this,$sformatf("*apb_agt_cfg[%0d]*",i),"apb_agt_config",apb_agt_cfg[i]);	    				
  			end
		end
		

  		if(has_aux_agent)
		begin
			aux_agt_cfg=new[no_of_aux_agent];
			foreach(aux_agt_cfg[i])
			begin
				aux_agt_cfg[i]=aux_agt_config::type_id::create($sformatf("apb_agt_cfg[%0d]",i));
				aux_agt_cfg[i].is_active = UVM_ACTIVE;
				//get method
				if(!uvm_config_db #(virtual aux_if)::get(this,"","aux_if",aux_agt_cfg[i].vif))
					`uvm_fatal("TEST","can not get virtual aux interface handle inside test class")

				//uvm_config_db #(aux_agt_config)::set(this,$sformatf("*aux_agt_cfg[%0d]*",i),"aux_agt_config",aux_agt_cfg[i]);	
			end

		end


		if(has_gpio_agent)
		begin
			gpio_agt_cfg=new[no_of_gpio_agent];
			foreach(gpio_agt_cfg[i])
			begin
				gpio_agt_cfg[i]=gpio_agt_config::type_id::create($sformatf("gpio_agt_cfg[%0d]",i));
				gpio_agt_cfg[i].is_active=UVM_ACTIVE;
				//get the virtual interface
				if(!uvm_config_db #(virtual gpio_if)::get(this,"","gpio_if",gpio_agt_cfg[i].vif))		
					`uvm_fatal("TEST","can not get virtual gpio interface handle in the test class")	

				//uvm_config_db #(gpio_agt_config)::set(this,$sformatf("*gpio_agt_cfg[%0d]*",i),"gpio_agt_config",gpio_agt_cfg[i]);
			end
		end

		gpio_env_cfg.has_apb_agent=has_apb_agent;
		gpio_env_cfg.has_aux_agent=has_aux_agent;
		gpio_env_cfg.has_gpio_agent=has_gpio_agent;

		gpio_env_cfg.no_of_apb_agent=no_of_apb_agent;
		gpio_env_cfg.no_of_aux_agent=no_of_aux_agent;
		gpio_env_cfg.no_of_gpio_agent=no_of_gpio_agent;

		gpio_env_cfg.apb_agt_cfg=new[gpio_env_cfg.no_of_apb_agent];
		foreach(apb_agt_cfg[i])
		begin
			gpio_env_cfg.apb_agt_cfg[i]=apb_agt_cfg[i];
		end

		gpio_env_cfg.aux_agt_cfg=new[gpio_env_cfg.no_of_aux_agent];
		foreach(aux_agt_cfg[i])
		begin
			gpio_env_cfg.aux_agt_cfg[i]=aux_agt_cfg[i];
		end	

		gpio_env_cfg.gpio_agt_cfg=new[gpio_env_cfg.no_of_gpio_agent];
		foreach(gpio_agt_cfg[i])
		begin
			gpio_env_cfg.gpio_agt_cfg[i]=gpio_agt_cfg[i];
		end

		uvm_config_db #(gpio_env_config)::set(this,"*","gpio_env_config",gpio_env_cfg);	

		gpio_envh=gpio_env::type_id::create("gpio_envh",this);	

  	endfunction

	function void end_of_elaboration_phase(uvm_phase phase);
  		uvm_top.print_topology();
	endfunction
endclass


////////////test case to check reset ////////////////////
class gpio_reset_test extends gpio_base_test;
        `uvm_component_utils(gpio_reset_test)

        apb_rst_seqs apb_rst_seqh;

        function new(string name="gpio_reset_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_rst_seqh=apb_rst_seqs::type_id::create("apb_rst_seqh");
                phase.raise_objection(this);
                apb_rst_seqh.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask
endclass

////////////test case for gpio pulled as input mode////////////////////
class gpio_in_test extends gpio_base_test;
        `uvm_component_utils(gpio_in_test)

	apb_in_seqs apb_in_seqh;

        function new(string name="gpio_in_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_in_seqh=apb_in_seqs::type_id::create("apb_in_seqh");
		phase.raise_objection(this);				
		
                apb_in_seqh.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask
endclass

/////////////////test case for gpio as input with interrupt mode///////////
class gpio_intr_test extends gpio_base_test;
        `uvm_component_utils(gpio_intr_test)

	apb_seqs_intr apb_seqh_intr;	

        function new(string name="gpio_intr_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_seqh_intr=apb_seqs_intr::type_id::create("apb_seqh_intr");
		phase.raise_objection(this);				
                apb_seqh_intr.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask
endclass

///////////////test case for gpio as output mode//////////////////////
class gpio_out_test extends gpio_base_test;
        `uvm_component_utils(gpio_out_test)

        apb_seqs_out apb_seqh_out;

        function new(string name="gpio_out_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_seqh_out=apb_seqs_out::type_id::create("apb_seqh_out");
                phase.raise_objection(this);
                apb_seqh_out.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask
endclass

///////////////test case for gpio as bidir mode//////////////////////
class apb_bidir_test extends gpio_base_test;
        `uvm_component_utils(gpio_out_test)

        apb_seqs_bid apb_seqh_bid;

        function new(string name="gpio_bidir_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_seqh_bid=apb_seqs_bid::type_id::create("apb_seqh_bid");
                phase.raise_objection(this);
                apb_seqh_bid.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask
endclass

///////////////////test case for gpio driven by aux in/////////////////
class gpio_auxin_test extends gpio_base_test;
        `uvm_component_utils(gpio_auxin_test)

        apb_seqs_auxin apb_seqh_auxin;

        function new(string name="gpio_auxin_test",uvm_component parent);
                super.new(name,parent);
        endfunction

        task run_phase(uvm_phase phase);

                apb_seqh_auxin=apb_seqs_auxin::type_id::create("apb_seqh_auxin");
                phase.raise_objection(this);
                apb_seqh_auxin.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
                #1000;
                phase.drop_objection(this);
        endtask

endclass

///////////////test case for apb data read sequence/////////////////////
/*class gpio_data_read_test extends gpio_base_test;
	`uvm_component_utils(gpio_data_read_test)

	gpio_data_read_seqs gpio_data_read_seqh;

	function new(string name="gpio_data_read_test",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
	
		gpio_data_read_seqh=gpio_data_read_seqs::type_id::create("gpio_data_read_seqh");
		phase.raise_objection(this);
		gpio_data_read_seqh.start(gpio_envh.apb_agt_toph.apb_agt[0].seqrh);
		#100;
		phase.drop_objection(this);
	endtask		

endclass*/
//////////////////test case for aux_in sequence////////////////////////
/*class gpio_aux_test extends gpio_base_test;
	`uvm_component_utils(gpio_aux_test)

	gpio_aux_sequence gpio_aux_seqh;
	
	function new(string name="gpio_aux_test",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
		  `uvm_info("TEST","Entered run_phase",UVM_NONE)

		phase.raise_objection(this);				
		gpio_aux_seqh=gpio_aux_sequence::type_id::create("gpio_aux_seqh");
		gpio_aux_seqh.start(gpio_envh.aux_agt_toph.aux_agt[0].seqrh);
		#1000;		
		phase.drop_objection(this);
	endtask
endclass

//////////////test case for gpio with output ctrl////////////////////
class gpio_test_ctrl00 extends gpio_base_test;
	`uvm_component_utils(gpio_test_ctrl00)

	
	function new(string name="gpio_test_ctrl00",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
		
		gpio_seqs_ctrl00 gpio_seqh_ctrl00;
		
		phase.raise_objection(this);
		gpio_seqh_ctrl00=gpio_seqs_ctrl00::type_id::create("gpio_seqh_ctrl00");
		gpio_seqh_ctrl00.start(gpio_envh.gpio_agt_toph.gpio_agt[0].seqrh);
		#1000;
		phase.drop_objection(this);
	endtask
	
endclass

///////////////test case for gpio with input ctrl/////////////////////
class gpio_test_ctrl01 extends gpio_base_test;
	`uvm_component_utils(gpio_test_ctrl01)


	function new(string name="gpio_test_ctrl01",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
		
		gpio_seqs_ctrl01 gpio_seqh_ctrl01;
		
		phase.raise_objection(this);
		gpio_seqh_ctrl01=gpio_seqs_ctrl01::type_id::create("gpio_seqh_ctrl01");
		gpio_seqh_ctrl01.start(gpio_envh.gpio_agt_toph.gpio_agt[0].seqrh);
		#1000;
		phase.drop_objection(this);
	endtask
endclass

////////////////////test case for gpio with bidir ctrl//////////////////
class gpio_test_ctrl10 extends gpio_base_test;
	`uvm_component_utils(gpio_test_ctrl10)

	
	function new(string name="gpio_test_ctrl10",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
		
		gpio_seqs_ctrl10 gpio_seqh_ctrl10;
		
		phase.raise_objection(this);
		gpio_seqh_ctrl10=gpio_seqs_ctrl10::type_id::create("gpio_seqh_ctrl10");
		gpio_seqh_ctrl10.start(gpio_envh.gpio_agt_toph.gpio_agt[0].seqrh);
		#1000;
		phase.drop_objection(this);
	endtask
endclass

//////////////////test case for gpio as togglr ctrl//////////////////////
class gpio_test_ctrl11 extends gpio_base_test;
	`uvm_component_utils(gpio_test_ctrl11)

	
	function new(string name="gpio_test_ctrl11",uvm_component parent);
		super.new(name,parent);
	endfunction

	task run_phase(uvm_phase phase);
		
		gpio_seqs_ctrl11 gpio_seqh_ctrl11;
		
		phase.raise_objection(this);
		gpio_seqh_ctrl11=gpio_seqs_ctrl11::type_id::create("gpio_seqh_ctrl11");
		gpio_seqh_ctrl11.start(gpio_envh.gpio_agt_toph.gpio_agt[0].seqrh);
		#1000;
		phase.drop_objection(this);
	endtask
endclass*/




































