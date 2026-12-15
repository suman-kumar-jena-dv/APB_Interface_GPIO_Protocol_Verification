class gpio_agt_config extends uvm_object;

	`uvm_object_utils(gpio_agt_config)

  	virtual gpio_if vif;

  	uvm_active_passive_enum is_active=UVM_ACTIVE;

  	function new(string name="gpio_agt_config");
    		super.new(name);
  	endfunction

endclass

