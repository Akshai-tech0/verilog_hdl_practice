module bidirectional_buff(inout a,b, input ctrl);
  
   bufif_1 BUF1 (b,a,ctrl);
   bufif_1 BUF2 (a,b,~ctrl);
  
 endmodule
 
 module bufif_1(output b, input a,ctrl);
   bufif1 (b,a,ctrl);
 endmodule