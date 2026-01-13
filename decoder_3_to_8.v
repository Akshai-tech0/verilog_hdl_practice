module decoder_3_to_8(input [2:0]a, output reg [7:0]d);
 
 always @(*)
   begin
    d[7]=a[2]&a[1]&a[0];
	d[6]=a[2]&a[1]&~a[0];
	d[5]=a[2]&~a[1]&a[0];
	d[4]=a[2]&~a[1]&~a[0];
	d[3]=~a[2]&a[1]&a[0];
	d[2]=~a[2]&a[1]&~a[0];
	d[1]=~a[2]&~a[1]&a[0];
	d[0]=~a[2]&~a[1]&~a[0];
	end

endmodule