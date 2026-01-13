module decoder(input [1:0]s,output [3:0]d);
    
	assign d[0]=~s[1]&~s[0];
	assign d[1]=~s[1]&s[0];
	assign d[2]=s[1]&~s[0];
	assign d[3]=s[1]&s[0];

endmodule

module bufif_1(input a,d, output y);
   bufif1(y,a,d); //primitive
endmodule

module mux(input [1:0]s,input[3:0]a, output wor y);

  wire [3:0]w;
 
 decoder D1(.s(s),.d(w)); //instantiation of decoder for control logic
 
 bufif_1 BF1(a[0],w[0],y);
 bufif_1 BF2(a[1],w[1],y);
 bufif_1 BF3(a[2],w[2],y);
 bufif_1 BF4(a[3],w[3],y); //instantiation of buffer
 
 endmodule