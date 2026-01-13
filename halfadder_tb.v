module halfadder_tb();
  reg a,b;
  wire sum,carry;
  integer i;
   
  halfadder DUT(.a(a), .b(b), .sum(sum), .carry(carry));
  
  initial
   begin
    {a,b}=0;
   initial 
   end
    begin
	 for(i=0; i<4; i=i+1)
	  {a,b}=i;
	  #10;
	end
	#20;
	$finish
  initial
   $monitor("a=%b,b=%b,sum=%b,carry=%b",a,b,sum,carry);
endmodule