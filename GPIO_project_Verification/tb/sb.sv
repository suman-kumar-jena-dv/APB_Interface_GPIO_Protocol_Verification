class gpio_sb extends uvm_scoreboard;

	`uvm_component_utils(gpio_sb)
	gpio_env_config gpio_env_cfg;

	uvm_tlm_analysis_fifo #(apb_xtn) apb_fifoh[];
	uvm_tlm_analysis_fifo #(aux_xtn) aux_fifoh[];
	uvm_tlm_analysis_fifo #(gpio_xtn) gpio_fifoh[];
  
	apb_xtn apb_xtnh;
	aux_xtn aux_xtnh;
	gpio_xtn gpio_xtnh;

	bit [31:0]prev_io_pad;
	bit [31:0]current_io_pad;
	bit [31:0]local_ints;
  
	function new(string name = "gpio_sb", uvm_component parent);
  		super.new(name, parent);
		if(!uvm_config_db #(gpio_env_config)::get(this,"","gpio_env_config",gpio_env_cfg))
			`uvm_fatal("SCOREBOARD","can not get gpio env cfg handle")

		apb_fifoh=new[gpio_env_cfg.no_of_apb_agent];
  		foreach(apb_fifoh[i]) 
		begin
    			apb_fifoh[i] = new($sformatf("apb_fifoh[%0d]", i),this);
 		end

		aux_fifoh=new[gpio_env_cfg.no_of_aux_agent];
		foreach(aux_fifoh[i])
		begin
			aux_fifoh[i]=new($sformatf("aux_fifoh[%0d]",i),this);
		end

		gpio_fifoh=new[gpio_env_cfg.no_of_gpio_agent];
		foreach(gpio_fifoh[i])
		begin
			gpio_fifoh[i]=new($sformatf("gpio_fifoh[%0d]",i),this);
		end

	endfunction



	task run_phase(uvm_phase phase);
		forever begin
			fork
				apb_fifoh[0].get(apb_xtnh);
				aux_fifoh[0].get(aux_xtnh);
				gpio_fifoh[0].get(gpio_xtnh);
			join	
				compare_data();
		end
	endtask

	task compare_data();
	//************************
	//input mode
	//************************
	
	if(apb_xtnh.rgpio_oe==32'h0000_0000)	
	begin
		if((apb_xtnh.rgpio_ctrl[0]==1'b0) && (apb_xtnh.rgpio_inte==32'h0000_0000))
			begin
				if(apb_xtnh.rgpio_in==gpio_xtnh.io_pad)
					begin
						`uvm_info(get_type_name(),"pulled input test passed",UVM_LOW)
					end
				else
					begin
						`uvm_error(get_type_name(),$sformatf("pulled input gpio_in mismatch expected=%h,actual=%h",gpio_xtnh.io_pad,apb_xtnh.rgpio_in))
					end
			end
	end
	//**************************
	//input with interrupt mode
	//*************************
	
	else if(apb_xtnh.rgpio_oe==32'h0000_0000)
	begin
		current_io_pad=gpio_xtnh.io_pad;

		if(apb_xtnh.rgpio_ctrl[0]==1'b1)
		begin
			for(int i=0;i<32;i++)
			begin
				if(apb_xtnh.rgpio_inte[i]==1'b1)
				begin
					if(apb_xtnh.rgpio_in[i]==gpio_xtnh.io_pad[i])
						begin
							`uvm_info(get_type_name(),$sformatf("gpio as input with interrupt mode compared successful,gpio_in[%0d]",i),UVM_LOW)
						end
					else
						begin
							`uvm_error(get_type_name(),$sformatf("input with interrupt mode unsuccessful,gpio_in[%0d],exp=0b,act=%0b",i,apb_xtnh.rgpio_in[i],gpio_xtnh.io_pad[i]))
						end

					//***********************************
					status_update();
					//***********************************
			
					if(apb_xtnh.rgpio_ints[i]==local_ints[i])
						begin
							`uvm_info(get_type_name(),$sformatf("gpio_ints[%0d] matched)",i),UVM_LOW)
						end
					else
						begin
							`uvm_error(get_type_name(),$sformatf("rgpio_ints[%0d],exp=%0b,act=%0b",i,apb_xtnh.rgpio_ints[i],local_ints[i]))
						end
				end
			end
		end
	
		prev_io_pad=current_io_pad;
	end

		//***********************************************
		// gpio as output mode
		//***********************************************
		else if(apb_xtnh.rgpio_oe==32'hffff_ffff)
		begin
			if(apb_xtnh.rgpio_inte==32'h0000_0000)
			begin
				if(apb_xtnh.rgpio_out==gpio_xtnh.io_pad)
					begin
						`uvm_info(get_type_name(),"gpio as output mode passed",UVM_INFO)		
					end
				else begin
					`uvm_error(get_type_name(),$sformatf("gpio as output mode failed,exp=%h,act=%h",apb_xtnh.rgpio_out,gpio_xtnh.io_pad))
					end
			end
			else
				`uvm_error(get_type_name(),$sformatf("rgpio_inte should go to zero because in output mode,actual=%h",apb_xtnh.rgpio_oe))		
			
		end

		//**********************************************
		//gpio as aux input mode
		//*****************************************
		else if(apb_xtnh.rgpio_oe==32'hffff_ffff)
		begin
			if((apb_xtnh.rgpio_aux==32'hffff_ffff) && (apb_xtnh.rgpio_inte==32'h0000_0000))
				begin
					if(gpio_xtnh.io_pad==aux_xtnh.aux_in)
						begin
							`uvm_info(get_type_name(),"gpio auxilary mode passed",UVM_LOW)
						end
					else begin
							`uvm_error(get_type_name(),$sformatf("gpio auxilary mode failed exp=%h,act=%h",aux_xtnh.aux_in,gpio_xtnh.io_pad))
					end
				end
			else begin
				`uvm_error(get_type_name(),$sformatf("rgpio_aux should go to high,act=%h",apb_xtnh.rgpio_aux))		
			end
		end

	endtask
	
		//*******************************
		//task for claculate status_update
		//*******************************
		task status_update();
			for(int i=0;i<32;i++)
			begin

				//****************************************
				//calculate the local_ints at falling edge
				//****************************************
				if(apb_xtnh.rgpio_ptrig[i]==1'b0)
				begin
					if(prev_io_pad[i]>current_io_pad[i])
						begin
							local_ints[i]=1'b1;
						end
					else
						begin
							local_ints[i]=1'b0;
						end
				end

				//***************************************
				//calculate the local_ints at rising edge
				//***************************************

				else if(apb_xtnh.rgpio_ptrig[i]==1'b1)
				begin
					if(prev_io_pad[i]<current_io_pad[i])
						begin
							local_ints[i]=1'b1;
						end
					else
						begin
							local_ints[i]=1'b0;
						end
				end
			end
		
		endtask
	
		
endclass




























