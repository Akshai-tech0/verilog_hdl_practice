module mux_4to1(a,s,y);
 input [3:0]a;
 input [1:0]s;
 output y;
 wire w1,w2;
 // functionality
 mux_2to1 M1(.a(a[0]),.b(a[1]),.s(s[0]),.y(w1));
 mux_2to1 M2(.a(a[2]),.b(a[3]),.s(s[0]),.y(w2));
 mux_2to1 M3(.a(w1),.b(w2),.s(s[1]),.y(y));
 
 endmodule