module counter_b(clk, sload, ena, aclr, data_in, counter);
input clk, sload, ena, aclr;
output reg [3:0] counter;
input [3:0] data_in;
always @ (posedge clk or negedge aclr)
begin
    if(~aclr) counter = 4'b0000;
    else if(sload) counter = data_in;
    else if(ena) counter = counter +1;
    else counter = counter;
end
endmodule

module frequency_divider (fin, fout, reset);
input fin, reset;
output reg fout;
wire [3:0] count;
reg sload;
counter_b u1 (fin, sload, 1'b1, reset, 4'b0000, count);
always @ (*)
begin
    if (count==4'h9) sload =1;
    else sload =0;
end
always @ (negedge fin or negedge reset)
begin
    if(~reset)
        fout<=0;
    else if(sload) fout <=~fout;
end
endmodule
