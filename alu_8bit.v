module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] ALU_Sel,
    output reg [7:0] ALU_Out,
    output reg Carry_Out,
    output Zero_Flag
);

    always @(*) begin
        Carry_Out = 1'b0;
        case (ALU_Sel)
            3'b000: {Carry_Out, ALU_Out} = A + B;
            3'b001: {Carry_Out, ALU_Out} = A - B;
            3'b010: ALU_Out = A & B;
            3'b011: ALU_Out = A | B;
            3'b100: ALU_Out = A ^ B;
            3'b101: ALU_Out = ~A;
            3'b110: ALU_Out = A << 1;
            3'b111: ALU_Out = A >> 1;
            default: ALU_Out = 8'b00000000;
        endcase
    end

    assign Zero_Flag = (ALU_Out == 8'b00000000) ? 1'b1 : 1'b0;

endmodule