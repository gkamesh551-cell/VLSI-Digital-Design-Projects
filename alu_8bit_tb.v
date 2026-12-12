`timescale 1ns/1ps
module alu_8bit_tb;
    reg  [7:0] A, B;
    reg  [2:0] ALU_Sel;
    wire [7:0] ALU_Out;
    wire Carry_Out, Zero_Flag;

    alu_8bit uut (
        .A(A), .B(B), .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out), .Carry_Out(Carry_Out), .Zero_Flag(Zero_Flag)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, alu_8bit_tb);
        A = 8'd255; B = 8'd1; ALU_Sel = 3'b000; #10;
        $display("ADD: %d + %d = %d | Carry=%b Zero=%b", A, B, ALU_Out, Carry_Out, Zero_Flag);
        A = 8'd25; B = 8'd25; ALU_Sel = 3'b001; #10;
        $display("SUB: %d - %d = %d | Carry=%b Zero=%b", A, B, ALU_Out, Carry_Out, Zero_Flag);
        A = 8'b10101100; B = 8'b11001010;
        ALU_Sel = 3'b010; #10; 
        ALU_Sel = 3'b011; #10; 
        ALU_Sel = 3'b100; #10; 
        ALU_Sel = 3'b101; #10;
        ALU_Sel = 3'b110; #10; 
        ALU_Sel = 3'b111; #10; 

        #10 $finish;
    end
endmodule