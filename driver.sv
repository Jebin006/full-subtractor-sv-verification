class driver;
	virtual intf vif;
	mailbox gen2drv;
	function new (virtual intf vif, mailbox gen2drv);
		this.vif = vif;
		this.gen2drv = gen2drv;
	endfunction
	task main();
      repeat (10)
			begin
				transaction trans;
				
            	gen2drv.get(trans);
				vif.a<=trans.a;
				vif.b<=trans.b;
				vif.c<=trans.c;
              
  				trans.display("Driver class signals");
              	#10;
			end
		endtask
	endclass