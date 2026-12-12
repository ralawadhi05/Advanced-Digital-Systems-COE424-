module d_ff(D, clock, Qb, rst);
input D, clock, rst;
output Qb;
reg Qb;
always@(posedge clock or negedge rst)
begin
    if (!rst) Qb <= 0;
    else Qb <= D;
end
endmodule

module s_register (S0, S1, CLK, clear, MSB_in, LSB_in, I, A, z);
input S0, S1, CLK, clear, MSB_in, LSB_in;
input [3:0]I;
output z;
output [3:0]A;
wire[3:0] Y;
d_ff d0 (Y[0], CLK, A[0], clear);
d_ff d1 (Y[1], CLK, A[1], clear);
d_ff d2 (Y[2], CLK, A[2], clear);
d_ff d3 (Y[3], CLK, A[3], clear);
mux4_1 m0 (Y[0], A[0], A[1], LSB_in, I[0],1,S1,S0);
mux4_1 m1 (Y[1], A[1], A[2], A[0], I[1],1,S1,S0);
mux4_1 m2 (Y[2], A[2], A[3], A[1], I[2],1,S1,S0);
mux4_1 m3 (Y[3], A[3], MSB_in, A[2], I[3],1,S1,S0);
assign z = ~A[3] & A[2] & ~A[1] & A[0];
endmodule
