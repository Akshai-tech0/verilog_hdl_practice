module alu(a,b,cmd,en,y_out);
 
 input [31:0]a,b;
 input en;
 input [3:0]cmd;
 output [63:0]y_out;
 //input output declaration
 
 parameter
  ADD  = 4'b0000,
  INC  = 4'b0001,
  SUB  = 4'b0010,
  DEC  = 4'b0011, 
  MUL  = 4'b0100,
  DIV  = 4'b0101,
  ShL  = 4'b0110,
  ShR  = 4'b0111,
  AND  = 4'b1000,
  OR   = 4'b1001,
  INV  = 4'b1010,
  NAND = 4'b1011,
  NOR  = 4'b1100,
  XOR  = 4'b1101,
  XNOR = 4'b1110,
  BUF  = 4'b1111;
  
  reg [63:0]y;
  //temporary out for always block
  
  
 always @(*)
  begin
   case (cmd)
	ADD    : y=a+b;
    INC    : y=a+1'b1;	
    SUB    : y=a-b; 
    DEC    : y=a-1'b1;  
    MUL    : y=a*b; 
    DIV    : y=(b!=0)?a/b:0; 
    ShL    : y=a<<2; 
    ShR    : y=a>>2; 
    AND    : y=a&&b; //logical AND
    OR     : y=a||b; //logical OR
    INV    : y=~a;
    NAND   : y=~(a&b);
    NOR    : y=~(a|b);
    XOR    : y=a^b;
    XNOR   : y=(a~^b);
    BUF    : y=a;
	default : y=64'b0;
	endcase
	
   end
//opcode operations

 assign y_out=(en) ? y : 64'hzzzz;  // assign main output if enabke is ON

endmodule 
    
  