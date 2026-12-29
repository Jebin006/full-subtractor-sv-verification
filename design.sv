// Code your design here
module full_subtractor (diff, borrow, a, b, c);
  input a, b, c;
  output diff, borrow;
  wire c1, c2, c3, a_inv;

  xor x1 (diff, a, b, c);
  not n1 (a_inv, a);
  and a1 (c1, a_inv, b);
  and a2 (c2, b, c);
  and a3 (c3, c, a_inv);
  or  o1 (borrow, c1, c2, c3);
endmodule