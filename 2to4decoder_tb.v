module decoder_2to4_tb();
 reg a,b;
 wire [3:0]d;
 integer i;
 // instantiation 
decoder_2to4 DUT(.a(a),.b(b),.d(d));
//functionality
initial
 begin
  {a,b}=0;
 end
 initial
 begin
  for (i=0;i<4;i=i+1)
   begin
    {a,b}=i;
	#10;
   end
   #20;
   $finish;
  end
 initial
 //display
 $monitor("For input A=%b and B=%b, the output is %b%b%b%b", a,b,d[3],d[2],d[1],d[0]);
 
 endmodule
