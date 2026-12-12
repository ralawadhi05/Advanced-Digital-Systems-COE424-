module moore_machine(input x, clk, reset, output y);
parameter start = 3'b000;
parameter got_0 = 3'b001;
parameter got_00 = 3'b010;
parameter got_000 = 3'b011;
parameter got_1 = 3'b100;
parameter got_11 = 3'b101;
parameter got_111 = 3'b110;
reg [2:0] next_state;
reg [2:0] current_state;
// state register
always @ (posedge clk , negedge reset)
begin
    if (!reset) current_state <= start;
    else current_state <= next_state;
end
// next state combinational logic
always @ (x, current_state)
begin
    case (current_state)
        start: if (x) next_state = got_1; else next_state = got_0;
        got_0: if (x) next_state = got_1; else next_state = got_00;
        got_00: if (x) next_state = got_1; else next_state = got_000;
        got_000: if (x) next_state = got_1; else next_state = got_000;
        got_1: if (x) next_state = got_11; else next_state = got_0;
        got_11: if (x) next_state = got_111; else next_state = got_0;
        got_111: if (x) next_state = got_111; else next_state = got_0;
        default: next_state = start;
    endcase
end
// output combinational logic
assign y = (current_state == got_000) || (current_state == got_111);
endmodule

module mealy_machine(input x, clk, reset, output reg y);
parameter start = 3'b000;
parameter got_0 = 3'b001;
parameter got_0s = 3'b010;
parameter got_1 = 3'b011;
parameter got_1s = 3'b100;
reg [2:0] next_state;
reg [2:0] current_state;
// state register
always @ (posedge clk , negedge reset)
begin
    if (!reset) current_state <= start;
    else current_state <= next_state;
end
// next state combinational logic
always @ (x, current_state)
begin
    case (current_state)
        start: if (x) next_state = got_1; else next_state = got_0;
        got_0: if (x) next_state = got_1; else next_state = got_0s;
        got_0s: if (x) next_state = got_1; else next_state = got_0s;
        got_1: if (x) next_state = got_1s; else next_state = got_0;
        got_1s: if (x) next_state = got_1s; else next_state = got_0;
        default: next_state = start;
    endcase
end
always @ (x, current_state)
    case (current_state)
        start: y=0;
        got_0: y=0;
        got_0s: if (x) y=0; else y=1;
        got_1: y=0;
        got_1s: if (x) y=1; else y=0;
        default: y=0;
    endcase
endmodule
