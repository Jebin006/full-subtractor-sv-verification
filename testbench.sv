`include "interface.sv"
`include "test.sv"
module testbench;
  	intf intff();
	test tst(intff);
	full_subtractor FA(
	.a(intff.a),
	.b(intff.b),
	.c(intff.c),
	.diff(intff.diff),
	.borrow(intff.borrow)
	);
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars;
	end
endmodule

