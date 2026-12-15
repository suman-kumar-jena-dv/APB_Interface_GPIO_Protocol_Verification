
interface apb_if(input bit clock); 
	logic presetn;
	logic pwrite;
	logic [31:0]paddr;
	logic [31:0]pwdata;
	logic psel;
	logic penable;
	logic [31:0]prdata;
	logic pready;
	logic irq;

	clocking apb_drv_cb @(posedge clock);
		default input #1 output #1;
		output presetn;
		output pwrite;
		output paddr;
		output pwdata;
		output psel;
		output penable;
		input prdata;
		input pready;
		input irq;
	endclocking

	clocking apb_mon_cb @(posedge clock);
		default input #1 output #1;
		input presetn;
		input pwrite;
		input paddr;
		input pwdata;
		input psel;
		input penable;
		input prdata;
		input pready;
		input irq;
	endclocking

	modport APB_DRV_MP(clocking apb_drv_cb);
	modport APB_MON_MP(clocking apb_mon_cb);

endinterface
