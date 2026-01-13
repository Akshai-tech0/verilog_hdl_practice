module mux_2to1(a,b,s,y);
 input a,b,s;
 output y;
 // Shannons Formula
 assign y=(a&~s)|(b&s);
 
 endmodule