module ALU_tb;
    reg [3:0] a, b;
    reg [1:0] op;
    reg invert, cin;
    wire cout;
    wire [3:0] result;
    ALU_4bit u (a,b,cout,cin,result,op,invert);
    initial
    begin
        a = 9; b = 2; invert = 0; cin = 0; op = 2'b00;
        #1 a = 4'hf; b = 5;
        #1 a = 8; b = 4'ha; invert = 1;
        #1 a = 4'hf; b = 0;
        #1 a = 4'he; b = 2; invert = 0; op = 2'b01;
        #1 a = 7; b = 1;
        #1 a = 4'hc; b = 4'hd; invert = 1;
        #1 a = 4'hb; b = 2;
        #1 a = 4'hf; b = 4'hf; invert = 0; op = 2'b10;
        #1 a = 4; b = 4'hb;
        #1 a = 4'hf; b = 2; cin = 1;
        #1 a = 5; b = 7;
        #1 a = 6; b = 0; invert = 1; cin = 0;
        #1 a = 5; b = 4'ha;
        #1 a = 4'hf; b = 1; cin = 1;
        #1 a = 8; b = 8;
        #1 op = 2'b11;
        #10 $stop;
    end
    initial
    $monitor($time*10, "ns    a = %h, b = %h, Binvert = %h, CarryIn = %h, Operation = %b, Result = %h, CarryOut = %h", a, b, invert, cin, op, result, cout);
endmodule
