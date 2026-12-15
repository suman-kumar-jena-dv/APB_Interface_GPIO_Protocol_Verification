//APB SLAVE INTERFACE module
/*
module slave_interface(input [31:0] PADDR,PWDATA,
                           input PCLK,PSEL,PENABLE,PWRITE,PRESET,
                           output reg[31:0] PRDATA,
                           output PREADY,
                           input gpio_inta_o,
                           output IRQ,output reg gpio_we,
                           output [31:0] gpio_adr,
                           output reg [31:0] gpio_dat_i,
                           input [31:0]gpio_dat_o,
                           output sys_clk,
                           output sys_rst);

parameter IDLE=2'b00,
          SETUP=2'b01,
          ENABLE=2'b10;

reg[1:0]STATE,NEXT_STATE;

//Operating states of APB

always@(posedge PCLK or posedge PRESET)
begin
    if(PRESET)
        STATE <= IDLE;
    else
        STATE<=NEXT_STATE;
end

always@(*)
begin
    case(STATE)

    IDLE:begin
            if(PSEL && !PENABLE)
                NEXT_STATE = SETUP;
            else
                NEXT_STATE = IDLE;
          end

    SETUP:begin
            if(PSEL && PENABLE)
                NEXT_STATE= ENABLE;
            else if(PSEL && !PENABLE)
                NEXT_STATE= SETUP;
            else
                NEXT_STATE= IDLE;
          end

    ENABLE:begin
                if(PSEL)
                    NEXT_STATE = SETUP;
                else
                    NEXT_STATE = IDLE;
           end

    default: NEXT_STATE = IDLE;

    endcase
end

assign PREADY=(STATE==ENABLE)||((STATE==IDLE && PRESET)?1'b1:1'b0);

//update the value of gpio_dat_i,prdata and gpio_we as per operating states of apb

always@(*)
begin
    if(PWRITE && STATE==ENABLE )
    begin
        gpio_dat_i=PWDATA;
        gpio_we=1'b1;
        PRDATA= 32'b0;
    end

    else if(!PWRITE && STATE ==ENABLE)
    begin
        PRDATA=gpio_dat_o;
        gpio_we=1'b0;
        gpio_dat_i=32'b0;
    end

    else
    begin
        gpio_dat_i=32'b0;
        gpio_we=1'b0;
        PRDATA=32'b0;
    end
end

//we are making sys_clk equal to PCLK similarly sys_rst is equal to rst ,
// gpio_adr is equal to PADDR and IRQ is equal to gpio_inta_o

assign IRQ=gpio_inta_o;
assign sys_clk=PCLK;
assign sys_rst=PRESET;
assign gpio_adr= PADDR;

endmodule */

module slave_interface	(	input pclk,
				input preset,
				input psel,
				input penable,
				input pwrite,
				output pready,
				input [31:0] pwdata,
				input [3:0] paddr,
				output reg [31:0] prdata,
				output irq,
				output sys_clk,
				output sys_rst,
				output reg gpio_we,
				output [3:0] gpio_addr,
				output reg [31:0] gpio_dat_i,
				input [31:0] gpio_dat_o,
				input gpio_inta_o
			);


	parameter idle = 2'd0;
	parameter setup = 2'd1;
	parameter enable = 2'd2;

	reg [1:0] pres, next;

	assign irq = gpio_inta_o;
	assign gpio_addr = paddr;
	assign sys_rst = preset;
	assign sys_clk = pclk;

	assign pready = ( (pres == enable) || (pres == idle && preset == 1'b1) ) ? 1'b1: 1'b0;

	always @ (posedge pclk or posedge preset)
	begin
		if (preset == 1'b1)
			pres <= idle;
		else
			pres <= next;
	end

	always @ (*)
	begin
		case(pres)
			idle:	begin
					if(psel == 1'b1 && penable == 1'b0)
						next = setup;
					else
						next = idle;
				end

			setup:	begin
					if(psel == 1'b1 && penable == 1'b1)
						next = enable;
					else if(psel == 1'b1 && penable == 1'b0)
						next = setup;
					else
						next = idle;
				end

			enable:	begin
					if(psel == 1'b1)
						next = setup;
					else
						next = idle;
				end

			default: next = idle;
		endcase
	end


	always @ (*)
	begin
		if(pres == enable && pwrite == 1'b1)
		begin
			gpio_dat_i = pwdata;
			gpio_we = 1'b1;
			prdata = 32'd0;
		end

		else if(pres == enable && pwrite == 1'b0)
		begin
			gpio_dat_i = 32'd0;
			gpio_we = 1'b0;
			prdata = gpio_dat_o;
		end

		else
		begin
			gpio_dat_i = 32'd0;
			gpio_we = 1'b0;
			prdata = 32'd0;
		end
	end

endmodule


