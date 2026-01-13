module full_adder(A,B,Cin,Sum,Carry);
  input A,B,Cin;
  output Sum,Carry;
  wire w1,w2,w3;
  
  halfadder HA1(.a(A),.b(B),.sum(w1),.carry(w2));
  halfadder HA2(.a(w1),.b(c),.sum(Sum),.carry(w3));
  or OR1(Carry,w1,w2);
  
  endmodule
