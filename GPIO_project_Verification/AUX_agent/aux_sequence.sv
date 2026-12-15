
class aux_sequence_base extends uvm_sequence #(aux_xtn);
	`uvm_object_utils(aux_sequence_base)
	
	function new(string name="aux_sequence_base");
		super.new(name);
	endfunction

	/*task body();
		req=aux_xtn::type_id::create("req");
		start_item(req);
		req.randomize();
		finish_item(req);
	endtask*/

endclass

class aux_sequence extends aux_sequence_base;
	`uvm_object_utils(aux_sequence)

	function new(string name="aux_sequence");
		super.new(name);
	endfunction

	task body();
		req=aux_xtn::type_id::create("req");
		start_item(req);
		assert(req.randomize());
		    $display("SEQ : aux_in = %h", req.aux_in);
		finish_item(req);
	endtask

endclass
