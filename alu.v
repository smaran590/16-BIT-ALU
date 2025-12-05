module alu (
    input  [7:0] A, B,
    input  [3:0] sel,
    output reg [15:0] out
);

always @(*) begin
    case(sel)
        4'b0000: out = A + B;
        4'b0001: out = A - B;
        4'b0010: out = A * B;
        4'b0011: out = (B != 0) ? A / B : 16'd0; 
        4'b0100: out = A << 1;
        4'b0101: out = A >> 1;
        4'b0110: out = {A[6:0], A[7]};          
        4'b0111: out = {A[0], A[7:1]};           
        4'b1000: out = A & B;
        4'b1001: out = A | B;
        4'b1010: out = A ^ B;
        4'b1011: out = ~(A | B);
        4'b1100: out = ~(A & B);
        4'b1101: out = ~(A ^ B);
        4'b1110: out = (A > B)  ? 16'd1 : 16'd0;
        4'b1111: out = (A == B) ? 16'd1 : 16'd0;
        default: out = 16'dx;
    endcase
end
    endmodule