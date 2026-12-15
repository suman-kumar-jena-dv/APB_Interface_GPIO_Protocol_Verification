
module top;

	`include "uvm_macros.svh"
	import uvm_pkg::*;
	import test_pkg::*;

	bit clock;
	bit eclock;
	
	initial begin
	clock=1'b0;
	forever #(10) clock=~clock;
	end

	initial begin
	eclock=1'b0;
	forever #(15) eclock=~eclock;
	end

	//interface instantiation
	apb_if in0(clock);
	aux_if in1(clock);
	gpio_if in2(clock);

	gpio_top DUT(.pclk(clock),
		.preset(in0.presetn),
		.pwrite(in0.pwrite),
		.paddr(in0.paddr),
		.pwdata(in0.pwdata),
		.psel(in0.psel),
		.penable(in0.penable),
		.prdata(in0.prdata),
		.pready(in0.pready),
		.irq(in0.irq),
		.aux_in(in1.aux_in),
		.io_pad(in2.io_pad),
		.ext_clk_pad_i(eclock));	

	initial begin
	uvm_config_db #(virtual apb_if)::set(null,"*","apb_if",in0);
	uvm_config_db #(virtual aux_if)::set(null,"*","aux_if",in1);
	uvm_config_db #(virtual gpio_if)::set(null,"*","gpio_if",in2);
	run_test();
	end
endmodule

