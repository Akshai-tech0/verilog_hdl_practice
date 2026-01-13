module decoder_2to4(a,b,d);
 input a,b;
 output [3:0]d;
 // decoder functionality
 assign d[0]=~a&~b;
 assign d[1]=~a&b;
 assign d[2]=a&~b;
 assign d[3]=a&b;
 
 endmodule
 