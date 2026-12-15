class apb_seqs_base extends uvm_sequence#(apb_xtn);
	`uvm_object_utils(apb_seqs_base)
	
	function new(string name="apb_seqs_base");
		super.new(name);
	endfunction

	/*task body();
		req=apb_xtn::type_id::create("req");
		start_item(req);
		req.randomize();
		finish_item(req);
	endtask*/

endclass

class apb_rst_seqs extends apb_seqs_base;
        `uvm_object_utils(apb_rst_seqs)

        function new(string name="apb_rst_seqs");
                super.new(name);
        endfunction

        task body();
                req=apb_xtn::type_id::create("req");
                start_item(req);
                assert(req.randomize()with{presetn==1;});//it will chcek reset is working properly or not,that means all registers are reset as per spec
                finish_item(req);
        endtask
endclass

////////////////////gpio as polled input mode////////////////
class apb_in_seqs extends apb_seqs_base;
	`uvm_object_utils(apb_in_seqs)

	function new(string name="apb_in_seqs");
		super.new(name);
	endfunction

	task body();
		req=apb_xtn::type_id::create("req");

		//write to rgpio_oe all 32 bit as zero
		start_item(req);
		assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h8;pwdata==32'b0;});
		finish_item(req);

		//write to the rgpio_ctrl[inte] as zero
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h18;pwdata==32'h0;});
                finish_item(req);

		//write to the rgpio_inte(interrupt enable) as zero
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'hc;pwdata==32'h0;});
                finish_item(req);

		//read from the rgpio_in 
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b0;paddr==32'h0;});
                finish_item(req);

		//read from the rgpio_oe(output enable)
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b0;paddr==32'h8;});
                finish_item(req);

	endtask
endclass

/////////////////gpio as input with interrupt mode/////////////
class apb_seqs_intr extends apb_seqs_base;
	`uvm_object_utils(apb_seqs_intr)

	function new(string name="apb_seqs_intr");
                super.new(name);
        endfunction

        task body();
                req=apb_xtn::type_id::create("req");

		//configure the rgpio_oe register as zero
                start_item(req);
		assert(req.randomize() with {presetn==0;pwrite==1'b1;paddr==32'h8;pwdata==32'h0;});
                finish_item(req);

		//configure the rgpio_ints reg as zero because as there may be some interrupt is pending before
		start_item(req);
		assert(req.randomize() with {presetn==0;pwrite==1'b1;paddr==32'h1c;pwdata==32'h0;});	
		finish_item(req);

		//configure the rgpio_ctrl reg as 2'01(msb 0 means there is no interrupt pending
		//					lsb 0 means the interrupt is disable)					
		start_item(req);
		assert(req.randomize() with {presetn==0;pwrite==1'b1;paddr==32'h18;pwdata==32'h0000_0001;});
		finish_item(req);

		//write to the rgpio_inte reg some data which we want to make as interrupt
		start_item(req);
		assert(req.randomize with {presetn==0;pwrite==1'b1;paddr==32'hc;pwdata==32'h0000_ffff;});//here 32'h0000_ffff
		//means 1st 4 byte as normal input mode and next 4 byte as interrupt mode but we can configure as per our requirment
		finish_item(req);

		//read from the rgpio_in reg whcih it will update in the input mode
                start_item(req);
                assert(req.randomize with {presetn==0;pwrite==1'b0;paddr==32'h0;});
                finish_item(req);
		
		//write to the rgpio_ptrig(trigger reg) as per requirment
		start_item(req);
                assert(req.randomize() with {presetn==0;pwrite==1'b1;paddr==32'h10;pwdata==32'h0000_ffff;});//ptrig=0 means interrupt will trigger at negetive edge
												//ptrig=1 means interrupt will triggered at positive edge
		//here lsb 4 bits are in interrupt mode so for that interrupt will trigger at posedge we are setting like that					
                finish_item(req);
	
                //read from the rgpio_oe register
                start_item(req);
                assert(req.randomize() with {presetn==0;pwrite==1'b0;paddr==32'h8;});
                finish_item(req);

                //read from the rgpio_ints register
                start_item(req);
                assert(req.randomize() with {presetn==0;pwrite==1'b0;paddr==32'h1c;});
                finish_item(req);

                //read from the rgpio_ctrl register
                start_item(req);
                assert(req.randomize() with {presetn==0;pwrite==1'b0;paddr==32'h18;});
                finish_item(req);

                //read from the rgpio_inte register
                start_item(req);
                assert(req.randomize with {presetn==0;pwrite==1'b0;paddr==32'hc;});
                finish_item(req);

		//read from the rgpio_ptrig register
                start_item(req);
                assert(req.randomize() with {presetn==0;pwrite==1'b0;paddr==32'h10;});
                finish_item(req);
	
        endtask
endclass

///////////////gpio pulled as output mode/////////////////////
class apb_seqs_out extends apb_seqs_base;
        `uvm_object_utils(apb_seqs_out)

        function new(string name="apb_seqs_out");
                super.new(name);
        endfunction

        task body();
                req=apb_xtn::type_id::create("req");

		//write to the rgpio_oe reg(output enable) as all bits are set
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h03;pwdata==32'hffff_ffff;});
                finish_item(req);

		//write to the rgpio_out register as per requrement which we need to drive
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h04;});
                finish_item(req);

		//Disable the rgpio_inte reg(interrupt enable) 
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h08;pwdata==32'h0000_0000;});
                finish_item(req);

		//read from the rgpio_out register what ever we previously written
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b0;paddr==32'h04;});
                finish_item(req);

		//read from the rgpio_oe register what ever we written
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h04;});
                finish_item(req);

		//read from the rgpio_in register what is there in that register previously
                start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h04;});
                finish_item(req);

        endtask
endclass


///////////////gpio as bidirectional mode/////////////
class apb_seqs_bid extends apb_seqs_base;
        `uvm_object_utils(apb_seqs_bid)

        function new(string name="apb_seqs_bid");
                super.new(name);
        endfunction

        task body();
                req=apb_xtn::type_id::create("req");
		
		//set the rgpio_oe reg for toggle(first set it to 0 and then next toggle it to 1)
                start_item(req);
		assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h08;pwdata==32'h0f0f_0f0f;});
                finish_item(req);

		//if interrupt is there rgpio_ctrl[0]=1 or else no.
		//if interrupt is there
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h18;pwdata==32'h0000_0001;});
                finish_item(req);

		//if no interrupt rgpio_ctrl[0]=0
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h18;pwdata==32'h0000_0000;});
                finish_item(req);

		//set the rgpio_out to drive the data in the output mode
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h04;pwdata==32'hABCD_1234;});
                finish_item(req);

		//if interrupt is there then rgpio_inte reg set to 1 or else 0
		//there is no interrupt
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h0c;pwdata==32'h0000_0000;});
                finish_item(req);
		
		//if there is interrupt,here lsb 4 bits are set as interrupt mode
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h0c;pwdata==32'h0000_ffff;});
                finish_item(req);

		//set the rgpio_ptrig if 0 then triggering of interrupt will at negedge or if 1 then at posedge
		//triggering at posedge
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h10;pwdata==32'h0000_ffff;});
                finish_item(req);

		//trigger at negedge
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h10;pwdata==32'h0000_0000;});
                finish_item(req);

		//read from the rgpio_in register in the input mode
		start_item(req);
		assert(req.randomize() with {presetn==1;pwrite==1'b0;paddr==32'h04;});
		finish_item(req);

        endtask
endclass


/////////////////gpio driven by aux input//////////////
class apb_seqs_auxin extends apb_seqs_base;
        `uvm_object_utils(apb_seqs_auxin)

        function new(string name="apb_seqs_auxin");
                super.new(name);
        endfunction

        task body();
                req=apb_xtn::type_id::create("req");

		//set the rgpio_oe to enable the output driver to drive with aux input
                start_item(req);
		assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h08;pwdata==32'hffff_ffff;});
                finish_item(req);

		//set the rgpio_aux[0] reg to enable the multiplexing of aux_in to the gpio output
		start_item(req);
                assert(req.randomize() with {presetn==1;pwrite==1'b1;paddr==32'h14;pwdata==32'hffff_ffff;});
                finish_item(req);

        endtask
endclass

/*class apb_data_read_seqs extends apb_seqs_base;

	`uvm_object_utils(apb_data_read_seqs)

	function new(string name="apb_data_read_seqs");
		super.new(name);
	endfunction

	task body();
		super.body();
	
		repeat(1)
		begin
			req=apb_xtn::type_id::create("req");
	
			//configure the rgpio_in register
			start_item(req);
			assert(req.randomize() with {pwrite==1'b0;paddr==32'h00;});
			finish_item(req);	

			//configure the rgpio_intrs register
			start_item(req);
			assert(req.randomize() with {pwrite==1'b0;paddr==32'h1c;});
			finish_item(req);
		end
	endtask

endclass*/























































