module alu_tb();
  reg [31:0]a,b;
  reg [3:0]cmd;
  reg en;
  wire [63:0] y;
  integer i,j,k;
  //declaration
  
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
  
  alu DUT(.a(a),.b(b),.cmd(cmd),.y_out(y),.en(en));
  //instantiation
  
  //tasks
  //1.Initialization
  task initialize 
   begin
    {a,b,en,cmd}=0;
    end
  endtask
  //2.Enable signal
  task en_oe(input j)
    begin 
	 en = j;
	end
   endtask
  //3. drive inputs
  task inputs(input [31:0]j,k)
    begin
	 a=j;
	 b=k;
	end
   endtask
  //4.Command Generation
  task cmd_gen (output reg [3:0]cmd)
    begin 
	 for (i=0;i<16;i=i+1)
	  begin
	    cmd=i;
	    #5;
		end
	#5;
	end
	endtask
	//5. Delay Generation
	task delay
	 begin
	    #10;
		end
	endtask
	
	reg [4*8:0] string_cmd;
	
	
	//process
	always @(cmd)
	 begin
	    case (cmd)
		ADD  : string_cmd ="ADD";
        INC  : string_cmd ="INC";
        SUB  : string_cmd ="SUB";
        DEC  : string_cmd ="DEC";
        MUL  : string_cmd ="MUL";
        DIV  : string_cmd ="DIV";
        ShL  : string_cmd ="ShL";
        ShR  : string_cmd ="ShR";
        AND  : string_cmd ="AND";
        OR   : string_cmd ="OR";
        INV  : string_cmd ="INV";
        NAND : string_cmd ="NAND";
        NOR  : string_cmd ="NOR";
        XOR  : string_cmd ="XOR";
        XNOR : string_cmd ="XNOR";
        BUF  : string_cmd ="BUF";
		endcase
	end
	
	//actual verification
	initial 
	begin
	 initialize;
	 en_oe(1'b1);
	 for (j=0;j<16;j=j+1)
	  begin
	    for (k=0;k<16;k=k+1)
		 begin
		    inputs(j,k);
			cmd_gen(cmd);
			delay;
			end
		end
	en_oe(1'b0);
	cmd=ADD;
	inputs(32'd14,32'd13);
	delay;
	en_oe(1'b1);
	cmd=INC;
	inputs(32'd17,32'd21);
	delay;
	$finish;
	end
	
	initial
	 $monitor("A=%b,B=%b,enable=%b,command=%s,output=%b",a,b,en,string_cmd,y);
	 
	endmodule
	 
		
                
	
	

  