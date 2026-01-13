module ripple_carry_adder (A,B,Cin,Sum,Carry);
input [3:0]A,B;
input Cin;
output [3:0] Sum;
output Carry;
wire w1,w2,w3;

//functioanlity and instantiation

full_adder FA1(.A(A[0]),.B(B[0]),.Cin(Cin),.Sum(Sum[0]),.Carry(w1));
full_adder FA2(.A(A[1]),.B(B[1]),.Cin(w1),.Sum(Sum[1]),.Carry(w2));
full_adder FA3(.A(A[2]),.B(B[2]),.Cin(w2),.Sum(Sum[2]),.Carry(w3));
full_adder FA4(.A(A[3]),.B(B[3]),.Cin(w3),.Sum(Sum[3]),.Carry(Carry));

endmodule

// full adder module
module full_adder (
    input  A,
    input  B,
    input  Cin,
    output Sum,
    output Carry
);

assign Sum   = A ^ B ^ Cin;
assign Carry = (A & B) | (B & Cin) | (A & Cin);

endmodule
