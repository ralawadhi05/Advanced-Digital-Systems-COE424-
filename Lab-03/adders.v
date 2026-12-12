module full_adder(s, c_out, x, y, c_in);
output wire s, c_out;
input wire x, y, c_in;
wire s1, c1, c2, c3;
xor G1 (s1, x, y);
and G2 (c1, x, y);
and G3 (c2, x, c_in);
and G4 (c3, y, c_in);
xor G5 (s, s1, c_in);
or G6 (c_out, c1, c2, c3);
endmodule

module adder_4bit (a, b, c_in, c_out, sum);
input wire [3:0]a, b;
input wire c_in;
output wire c_out;
output wire [3:0]sum;
wire temp1, temp2, temp3;
full_adder u1 (sum[0], temp1, a[0], b[0], c_in);
full_adder u2 (sum[1], temp2, a[1], b[1], temp1);
full_adder u3 (sum[2], temp3, a[2], b[2], temp2);
full_adder u4 (sum[3], c_out, a[3], b[3], temp3);
endmodule

module adder_8bit (sum, c_out, a, b, c_in);
input wire [7:0]a, b;
input wire c_in;
output wire c_out;
output wire [7:0]sum;
wire temp1;
adder_4bit u1 (sum[3:0], temp1, a[3:0], b[3:0], c_in);
adder_4bit u2 (sum[7:4], c_out, a[7:4], b[7:4], temp1);
endmodule
