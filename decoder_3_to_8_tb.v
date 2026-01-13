module decoder_3_to_8_tb();
 reg [2:0]a;
 wire [7:0]y;
 integer i;
 
 //instantiation
 decoder_3_to_8 DUT(.a(a),.d(y));
 
 initial
  begin
    for (i=0;i<8;i=i+1)
	 begin
	    a=i;
		#10;
		end
	#20
	$finish;
	end
	
initial
  $monitor ("for input signal%b , the output is %b", a,y);
  
 endmodule