class transaction;
	rand bit a;
	rand bit b;
	rand bit c;
	bit diff;
	bit borrow;
	function void display (string name);
  		$display("__________%s_________", name);
		$display("a=%0b,b=%0b,c=%0b, diff=%0b, borrow_out=%0b", a, b, c, diff, borrow);
  		$display(".................");
	endfunction
endclass