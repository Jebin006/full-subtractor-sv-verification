class monitor;
  
	virtual intf vif;
	mailbox mon2scb;
	function new (virtual intf vif, mailbox mon2scb);
		this.vif = vif;
		this.mon2scb = mon2scb;
	endfunction

  	task main();
      repeat (10)
			begin
				transaction trans;
              	#5;
				trans = new();
				
              	trans.a = vif.a;
				trans.b = vif.b;
				trans.c = vif.c;
				trans.diff = vif.diff;
				trans.borrow = vif.borrow;
				
              	mon2scb.put(trans);
  				trans.display("monitor class signals");
              	#5;
			end
	endtask
endclass