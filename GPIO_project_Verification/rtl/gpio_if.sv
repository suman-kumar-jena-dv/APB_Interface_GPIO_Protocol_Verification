
interface gpio_if(input bit clock,ext_clk_pad);
	wire [31:0]io_pad;
	//logic ext_clk_pad;

	clocking gpio_drv_cb @(posedge clock or posedge ext_clk_pad);
		
		default input #1 output #1;
		output io_pad;
		//output ext_clk_pad;
	endclocking

	clocking gpio_mon_cb @(posedge clock or posedge ext_clk_pad);
		default input #1 output #1;
		input io_pad;
		//input ext_clk_pad;
	endclocking

	modport GPIO_DRV_MP(clocking gpio_drv_cb);
	modport GPIO_MON_MP(clocking gpio_mon_cb);

endinterface
		
