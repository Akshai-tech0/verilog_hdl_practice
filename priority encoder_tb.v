module priority_encoder_tb();

 reg [7:0]a;
 wire [2:0]y;
 integer j;
 
 priority_encoder DUT(.a(a),.y(y));
 
 task initialize; begin
    a=8'd0; end
	endtask
	
task inputs (input [7:0]i);
    begin
	a=i;
	end
endtask

task delay();	
    #10
	endtask
	
//process
initial
 begin
    for (j=0;j<256;j=j+1)
	 begin
	    initialize;
		inputs(j);
		delay;
		end $finish;
	end
	
initial
    $monitor("for input %b the output is %b",a,y);
	
endmodule
		
    