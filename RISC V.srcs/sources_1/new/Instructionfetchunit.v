
module instruction_fetch_unit(
    input clk,
    input reset,

    input [31:0] imm_address,
    input [31:0] imm_address_jump,

    input beq,
    input bneq,
    input bge,
    input blt,
    input jump,

    output reg [31:0] pc,
    output reg [31:0] current_pc
);

wire branch_taken;

assign branch_taken = beq | bneq | bge | blt;

always @(posedge clk) begin

    if (reset) begin
        pc <= 32'd0;
        current_pc <= 32'd0;
    end

    else begin

        // JAL instruction
        if (jump) begin
            current_pc <= pc + 32'd4;
            pc <= pc + imm_address_jump;
        end

        // Branch instructions
        else if (branch_taken) begin
            pc <= pc + imm_address;
        end

        // Normal instruction
        else begin
            pc <= pc + 32'd4;
        end

    end
end

endmodule
