module alu_tb;

reg [7:0] A, B;
reg [3:0] sel;
wire [15:0] out; 

alu a1(A, B, sel, out);

initial begin
   
    $dumpfile("wave.vcd");
    $dumpvars(0, alu_tb);

    sel = 4'b0001; 

    A = 8'b0000_0100; B = 8'b0000_0010; #50;  
    A = 8'b1111_0000; B = 8'b0000_0001; #50;  
    A = 8'b1111_1111; B = 8'b1111_0000; #50;  

    $stop;
end

endmodule
