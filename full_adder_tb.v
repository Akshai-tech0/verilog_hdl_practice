module full_adder_tb();
 reg A,B,Cin;
 wire Sum,Carry;
 integer i;
 
 full_adder DUT(.A(A),.B(B),.Cin(Cin),.Sum(Sum),.Carry(Carry);
 
 initial
  begin
   {A,B,Cin}=0;
  end
 initial
   begin
     for(i=0;i<8;i=i+1)
	 {A,B,Cin}=i; #10
	 end
	#20 $finish
   end
 initial 
  $monitor("A=%b,B=%b,Cin=%b,Sum=%b,Carry=%b",A,B,Cin,Sum,Carry);
 endmodule 
 