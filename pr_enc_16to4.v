module pri_enc(input [15:0]a, output reg [3:0]y);

 

always @(*)
  begin
    
	case (1'b1)
	a[15] : y=4'd15;
	a[14] : y=4'd14;
	a[13] : y=4'd13;
	a[12] : y=4'd12;
	a[11] : y=4'd11;
	a[10] : y=4'd10;
	a[9] : y=4'd9;
	a[8] : y=4'd8;
	a[7] : y=4'd7;
	a[6] : y=4'd6;
	a[5] : y=4'd5;
	a[4] : y=4'd4;
	a[3] : y=4'd3;
	a[2] : y=4'd2;
	a[1] : y=4'd1;
	a[0] : y=4'd0;
	default : y=4'b0;
	
	endcase
  end 
  
  endmodule