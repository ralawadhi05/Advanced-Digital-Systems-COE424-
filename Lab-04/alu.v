module mux4_1 (Y,I0, I1,I2,I3,En,S1,S0);
input I0, I1,I2,I3,En,S1,S0;
output reg Y;
always @(*)
    begin
    if (En==0) Y = 0;
    else
    begin
        if ({S1,S0} == 0) Y = I0;
        else if ({S1,S0 } == 1) Y = I1;
        else if ({S1,S0} == 2) Y = I2;
        else if ({S1,S0 } == 3) Y = I3;
        else Y = 0;
    end
    end
endmodule

module ALU(Result, C_out,A,B, C_in, Binvert,op);
input A,B, C_in, Binvert;
input [1:0] op;
output Result;
wire x0, x3;
output reg C_out;
wire notB, Bout;
wire x1;
reg x2;
not gate1 (notB, B);
assign Bout =(Binvert) ? notB : B ;
or gate2 (x1, Bout, A);
assign x0 = (A & Bout);
always @(*)
    begin
         {C_out, x2} = A+Bout+C_in;
    end
assign x3=0;
mux4_1 m1 (Result,x0, x1,x2,x3,1,op[1],op[0]);
endmodule

module ALU_4bit (A,B,Cout,cin,Result,op, Binvert);
input[3:0] A,B;
input cin, Binvert;
input [1:0] op;
output [3:0] Result;
output Cout;
wire c0, c1, c2;
ALU H1(Result[0], c0,A[0],B[0], cin, Binvert,op);
ALU H2(Result[1], c1,A[1],B[1], c0, Binvert,op);
ALU H3(Result[2], c2,A[2],B[2], c1, Binvert,op);
ALU H4(Result[3], Cout,A[3],B[3], c2, Binvert,op);
endmodule
