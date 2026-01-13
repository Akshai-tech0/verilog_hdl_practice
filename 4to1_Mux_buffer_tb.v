module mux_tb();
 reg [3:0]a;
 reg [1:0]s;
 wire y;
 integer i,j;
 
 //instantiation
 mux DUT(.s(s),.a(a),.y(y));
 
 initial
  begin
    for (j=0;j<4;j=j+1)
	 begin
	  s=j; #10;
	 for (i=0;i<16;i=i+1)
      begin   
       a=i;
	  #10;
	  end
	 end
   #20
   $finish;
  end
  
  initial
  $monitor("For s=%b%b for the input stream A=%b%b%b%b , the output is %b", s[1],s[0],a[3],a[2],a[1],a[0],y);
  
endmodule
    