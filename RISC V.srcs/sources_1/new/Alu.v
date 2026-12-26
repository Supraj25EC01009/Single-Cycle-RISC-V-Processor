
module alu(
    input [31:0] src1,
    input [31:0] src2,
    input [5:0] alu_control,
    input [31:0] imm_val_r,
    input [4:0] shamt,
    output reg [31:0] result
);

always @(*) begin
    result = 32'b0;

    case (alu_control)

        // R-type operations
        6'b000001: result = src1 + src2;                  // ADD
        6'b000010: result = src1 - src2;                  // SUB
        6'b000011: result = src1 << src2[4:0];            // SLL
        6'b000100: result = ($signed(src1) < $signed(src2)); // SLT
        6'b000101: result = (src1 < src2);                // SLTU
        6'b000110: result = src1 ^ src2;                  // XOR
        6'b000111: result = src1 >> src2[4:0];            // SRL
        6'b001000: result = $signed(src1) >>> src2[4:0];  // SRA
        6'b001001: result = src1 | src2;                  // OR
        6'b001010: result = src1 & src2;                  // AND

        // Immediate operations
        6'b001011: result = src1 + imm_val_r;             // ADDI
        6'b001100: result = src1 << shamt;                // SLLI
        6'b001101: result = ($signed(src1) < $signed(imm_val_r)); // SLTI
        6'b001110: result = (src1 < imm_val_r);           // SLTIU
        6'b001111: result = src1 ^ imm_val_r;             // XORI
        6'b010000: result = src1 >> shamt;                // SRLI
        6'b010001: result = $signed(src1) >>> shamt;      // SRAI
        6'b010010: result = src1 | imm_val_r;             // ORI
        6'b010011: result = src1 & imm_val_r;             // ANDI

        // Address calculation for loads/stores
        6'b010100: result = src1 + imm_val_r;

        default: result = 32'b0;

    endcase
end

endmodule
