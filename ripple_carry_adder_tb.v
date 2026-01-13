module ripple_carry_adder_tb();
//inputs
reg [3:0] A,B;
reg Cin;
wire [3:0] Sum;
wire Carry;
integer i;

// instantiation

ripple_carry_adder DUT(.A(A),.B(B),.Cin(Cin),.Sum(Sum),.Carry(Carry));

//iteration
initial
 begin
   {A,B,Cin}=9'b000000000;
 end
initial
 begin
   for (i=0;i<512;i=i+1)
    begin
     {A,B,Cin}=i;
     #10;
     end
   #20; $finish;
 end
initial
 $monitor("A=%b,B=%b,Cin=%b,Sum=%b,Carry=%b",A,B,Cin,Sum,Carry);
//displaying the outputs
endmodule 