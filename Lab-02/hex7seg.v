module hex7seg (in_binary, out_7_seg);
    input wire [3:0] in_binary;
    output reg [6:0] out_7_seg;
    always @*
        case (in_binary)
            4'h0: begin out_7_seg = 7'b1000000; end
            4'h1: begin out_7_seg = 7'b1111001; end
            4'h2: begin out_7_seg = 7'b0100100; end
            4'h3: begin out_7_seg = 7'b0110000; end
            4'h4: begin out_7_seg = 7'b0011001; end
            4'h5: begin out_7_seg = 7'b0010010; end
            4'h6: begin out_7_seg = 7'b0000010; end
            4'h7: begin out_7_seg = 7'b1111000; end
            4'h8: begin out_7_seg = 7'b0000000; end
            4'h9: begin out_7_seg = 7'b0010000; end
            4'hA: begin out_7_seg = 7'b0001000; end
            4'hB: begin out_7_seg = 7'b0000011; end
            4'hC: begin out_7_seg = 7'b1000110; end
            4'hD: begin out_7_seg = 7'b0100001; end
            4'hE: begin out_7_seg = 7'b0000110; end
            4'hF: begin out_7_seg = 7'b0001110; end
            default: out_7_seg = 7'b1111111;
        endcase
endmodule
