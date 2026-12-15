class gpio_env extends uvm_env;

  	`uvm_component_utils(gpio_env)

  	gpio_env_config gpio_env_cfg;

  	//v_sequencer vseqrh;
  	gpio_sb gpio_sbh;
	
	apb_agt_top apb_agt_toph;
	aux_agt_top aux_agt_toph;
  	gpio_agt_top gpio_agt_toph;

	function new(string name = "gpio_env", uvm_component parent);
 		 super.new(name, parent);
	endfunction

	function void build_phase(uvm_phase phase);
  		super.build_phase(phase);

  		if (!uvm_config_db#(gpio_env_config)::get(this,"","gpio_env_config", gpio_env_cfg))
   			 `uvm_fatal("UART_ENV", "can not get the env config")

  		/*if (env_cfg.has_v_sequencer) vseqrh = v_sequencer::type_id::create("vseqrh", this);
  		if (env_cfg.has_uart_agent) begin
   			 uvm_config_db#(uart_env_config)::set(this, "agt_toph", "uart_env_config", env_cfg);
   			 agt_toph = uart_agt_top::type_id::create("agt_toph", this);
  		end*/

		apb_agt_toph=apb_agt_top::type_id::create("apb_agt_toph",this);
		aux_agt_toph=aux_agt_top::type_id::create("aux_agt_toph",this);
		gpio_agt_toph=gpio_agt_top::type_id::create("gpio_agt_toph",this);

		if (gpio_env_cfg.has_scoreboard) begin
			gpio_sbh = gpio_sb::type_id::create("gpio_sbh", this);

		end
	endfunction : build_phase

	function void connect_phase(uvm_phase phase);
  		super.connect_phase(phase);
  		/*if (env_cfg.has_v_sequencer && env_cfg.has_uart_agent) 
		begin
    			foreach (vseqrh.seqrh[i]) 
			begin
      				vseqrh.seqrh[i] = agt_toph.agth[i].seqrh;
    			end
  		end*/
  			
		if (gpio_env_cfg.has_scoreboard && gpio_env_cfg.has_apb_agent) 
		begin
    			foreach (apb_agt_toph.apb_agt[i]) 
			begin
      				apb_agt_toph.apb_agt[i].monh.apb_ap.connect(gpio_sbh.apb_fifoh[i].analysis_export);
    			end
  		end

		if (gpio_env_cfg.has_scoreboard && gpio_env_cfg.has_aux_agent) 
		begin
    			foreach (aux_agt_toph.aux_agt[i]) 
			begin
      				aux_agt_toph.aux_agt[i].monh.aux_ap.connect(gpio_sbh.aux_fifoh[i].analysis_export);
    			end
  		end

		if (gpio_env_cfg.has_scoreboard && gpio_env_cfg.has_gpio_agent) 
		begin
    			foreach (gpio_agt_toph.gpio_agt[i]) 
			begin
      				gpio_agt_toph.gpio_agt[i].monh.gpio_ap.connect(gpio_sbh.gpio_fifoh[i].analysis_export);
    			end
  		end


	endfunction

endclass 


