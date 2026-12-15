class gpio_sequence_base extends uvm_sequence#(gpio_xtn);
	`uvm_object_utils(gpio_sequence_base)
	
	function new(string name="gpio_sequence_base");
		super.new(name);
	endfunction

	/*task body();
		req=gpio_xtn::type_id::create("req");
		start_item(req);
		req.randomize();
		finish_item(req);
	endtask*/

endclass

class gpio_seqs_ctrl00 extends gpio_sequence_base;
	`uvm_object_utils(gpio_seqs_ctrl00)
	
	function new(string name="gpio_seqs_ctrl00");
		super.new(name);
	endfunction

	task body();
		super.body();
		repeat(1)
		begin
			req=gpio_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize() with {ctrl1==2'b00;});	
			finish_item(req);
		end
	endtask

endclass

class gpio_seqs_ctrl01 extends gpio_sequence_base;
	`uvm_object_utils(gpio_seqs_ctrl01)
	
	function new(string name="gpio_seqs_ctrl01");
		super.new(name);
	endfunction

	task body();
		super.body();
		repeat(1)
		begin
			req=gpio_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize() with {ctrl1==2'b01;});	
			finish_item(req);
		end
	endtask

endclass

class gpio_seqs_ctrl10 extends gpio_sequence_base;
	`uvm_object_utils(gpio_seqs_ctrl10)
	
	function new(string name="gpio_seqs_ctrl10");
		super.new(name);
	endfunction

	task body();
		super.body();
		repeat(1)
		begin
			req=gpio_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize() with {ctrl1==2'b10;});	
			finish_item(req);
		end
	endtask

endclass

class gpio_seqs_ctrl11 extends gpio_sequence_base;
	`uvm_object_utils(gpio_seqs_ctrl11)
	
	function new(string name="gpio_seqs_ctrl11");
		super.new(name);
	endfunction

	task body();
		super.body();
		repeat(1)
		begin
			req=gpio_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize() with {ctrl1==2'b11;});	
			finish_item(req);
		end
	endtask

endclass


	
