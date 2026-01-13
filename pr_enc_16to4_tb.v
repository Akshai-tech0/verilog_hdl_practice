module pri_enc_tb();
  
  reg [15:0] a;
  wire [3:0] y;
  integer i;
  
 //instantiation
 pri_enc DUT(.a(a),.y(y));

//tasks
task init;
    a=16'd0;
  endtask
  
task inputs(input [15:0]val);
   a=val;
   endtask
 
task delay;
  #10;
  endtask
  
 initial
  begin
    for (i=0;i<16;i=i+1)
	 begin
	    init;
		inputs(i[15:0]);
		delay;
		end
	$finish;
	end
	
	initial
	$monitor ("for input %b the output is %b",a,y);
	end
	
endmodule
	
		
