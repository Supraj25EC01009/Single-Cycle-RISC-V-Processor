
module control_unit(
    input reset,
    input [6:0] funct7,
    input [2:0] funct3,
    input [6:0] opcode,

    output reg [5:0] alu_control,
    output reg lb,
    output reg mem_to_reg,
    output reg bneq_control,
    output reg beq_control,
    output reg bgeq_control,
    output reg blt_control,
    output reg jump,
    output reg sw,
    output reg lui_control
);

always @(*) begin

    // Default values
    alu_control = 6'b000000;
    lb = 0;
    mem_to_reg = 0;
    bneq_control = 0;
    beq_control = 0;
    bgeq_control = 0;
    blt_control = 0;
    jump = 0;
    sw = 0;
    lui_control = 0;

    if (!reset) begin

        case (opcode)

            // R-type
            7'b0110011: begin
                case (funct3)
                    3'b000: begin
                        if (funct7 == 7'b0100000)
                            alu_control = 6'b000010;
                        else
                            alu_control = 6'b000001;
                    end
                    3'b001: alu_control = 6'b000011;
                    3'b010: alu_control = 6'b000100;
                    3'b011: alu_control = 6'b000101;
                    3'b100: alu_control = 6'b000110;
                    3'b101: begin
                        if (funct7 == 7'b0100000)
                            alu_control = 6'b001000;
                        else
                            alu_control = 6'b000111;
                    end
                    3'b110: alu_control = 6'b001001;
                    3'b111: alu_control = 6'b001010;
                endcase
            end

            // I-type arithmetic
            7'b0010011: begin
                case (funct3)
                    3'b000: alu_control = 6'b001011;
                    3'b001: alu_control = 6'b001100;
                    3'b010: alu_control = 6'b001101;
                    3'b011: alu_control = 6'b001110;
                    3'b100: alu_control = 6'b001111;
                    3'b101: begin
                        if (funct7 == 7'b0100000)
                            alu_control = 6'b010001;
                        else
                            alu_control = 6'b010000;
                    end
                    3'b110: alu_control = 6'b010010;
                    3'b111: alu_control = 6'b010011;
                endcase
            end

            // Load word
            7'b0000011: begin
                if (funct3 == 3'b010) begin
                    alu_control = 6'b010100;
                    lb = 1;
                    mem_to_reg = 1;
                end
            end

            // Store word
            7'b0100011: begin
                if (funct3 == 3'b010) begin
                    alu_control = 6'b010100;
                    sw = 1;
                end
            end

            // Branch instructions
            7'b1100011: begin
                case (funct3)
                    3'b000: begin
                        alu_control = 6'b000010;
                        beq_control = 1;
                    end
                    3'b001: begin
                        alu_control = 6'b000010;
                        bneq_control = 1;
                    end
                    3'b100: begin
                        alu_control = 6'b000010;
                        blt_control = 1;
                    end
                    3'b101: begin
                        alu_control = 6'b000010;
                        bgeq_control = 1;
                    end
                endcase
            end

            // Load upper immediate
            7'b0110111: begin
                lui_control = 1;
            end

            // Jump and link
            7'b1101111: begin
                jump = 1;
            end

        endcase
    end
end

endmodule
