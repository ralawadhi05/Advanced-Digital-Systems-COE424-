module Core (
    input clk,
    input [14:0] inst,
    output [3:0] Data_Out
);
wire LE, WE, cin, bin;
wire [1:0] op;
wire [2:0] dest_addr, addr_a, addr_b;
wire [3:0] lit_4, data_out1, data_out2, A;
wire cout;
//declare register file
reg [3:0] RF [0:7];
//decode instruction
assign LE = inst[14];
assign WE = inst[13];
assign op = inst[12:11];
assign cin = inst[10];
assign bin = inst[9];
assign dest_addr = inst[8:6];
assign addr_a = inst[5:3];
assign addr_b = inst[2:0];
assign lit_4 = inst[3:0];
//synchronous write to register file
always @ (posedge clk)
begin
    if(WE)
        RF[dest_addr] = Data_Out;
end
//read from register file
assign data_out1 = RF[addr_a];
assign data_out2 = RF[addr_b];
//mux to load literal_4
assign A = (LE) ? lit_4 : data_out1;
//instantiate alu_4_bit
ALU_4bit u2 (A,data_out2,cout,cin,Data_Out,op, bin);
endmodule
