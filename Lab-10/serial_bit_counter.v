module serial_bit_counter (clk, reset, s, A, result, done);
parameter s1 = 2'b00;
parameter s2 = 2'b01;
parameter s3 = 2'b10;
input [7:0] A;
input clk, reset, s;
reg [1:0] next_state, current_state;
reg [7:0] ashift;
wire a0;
output reg done;
output reg [3:0] result;
assign a0 = ashift[0];
// state register
always @ (posedge clk , negedge reset)
begin
    if (!reset) current_state <= s1;
    else current_state <= next_state;
end
always @ (posedge clk)
if (current_state == s1)
begin
    result <= 0;
    done <= 0;
    if (s) ashift <= A >> 1;
    else ashift <= A;
end
else if (current_state == s2)
begin
    ashift <= ashift >> 1;
    if (a0) result <= result + 1; else result <= result;
end
else done <= 1;
// next state combinational logic
always @ (*)
begin
    case (current_state)
        s1: begin if (s) next_state = s2; else next_state = s1; end
        s2: begin
            if (ashift==8'b0) next_state = s3;
            else begin
                next_state = s2;
            end
        end
        s3: begin if (s) next_state = s3; else next_state = s1; end
        default: next_state = s1;
    endcase
end
endmodule
