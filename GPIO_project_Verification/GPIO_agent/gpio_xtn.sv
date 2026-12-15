
class gpio_xtn extends uvm_sequence_item;
	`uvm_object_utils(gpio_xtn)

	rand logic [31:0]io_pad;
	rand bit [1:0]ctrl1;//for controlling the input and output mode

	function new(string name="gpio_xtn");
		super.new(name);
	endfunction

	function void post_randomize();
		if(ctrl1==2'b00)//output mode
			io_pad[31:0]=32'hzzzz_zzzz;
		else if(ctrl1==2'b01)//input mode
			io_pad[31:0]= $urandom;  //io_pad[31:0];
		else if(ctrl1==2'b10)//bi directional mode
			io_pad[31:16]=16'hzzzz;
		else
			io_pad=32'hAAAA_AAAA;

		    $display("POST_RANDOMIZE : ctrl1=%b io_pad=%h", ctrl1, io_pad);
			
	endfunction

	function void do_print(uvm_printer printer);
		super.do_print(printer);
		printer.print_field("ctrl1", ctrl1, 2, UVM_BIN);
		printer.print_field("io_pad",this.io_pad,32,UVM_HEX);
	endfunction

	
endclass
