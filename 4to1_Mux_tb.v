module mux_4to1_tb();

 reg [3:0]a;
 reg [1:0]s;
 wire y;
 integer i;
 
 //instantiation
 mux_4to1 DUT (.a(a),.s(s),.y(y));
 // function
 
 initial
  begin
   for (i=0;i<64;i=i+1)
    begin
	 {a,s}=i;
	 #10;
	end
  #20;
  $finish;
  end
  //display
  initial
  $monitor("For signal %b%b%b%b when s is %b%b the output signal is %b",a[3],a[2],a[1],a[0],s[1],s[0],y);

endmodule  