module bidirectional_buffer_tb();
   wire a,b;
   reg ctrl;
   reg temp_a, temp_b;
   
bidirectional_buffer(.a(a),.b(b),.ctrl(ctrl));
   
assign temp_a=b;
assign temp_b=a;

initial
 begin
  ctrl=1'b1;
  temp_b=1'b1;
  #10;
  ctrl=1'b0;
  temp_a=1'b1;
  #10; $finish;
  end
  
endmodule