module top_riscv(
    input clk,
    input reset
);

wire [31:0] pc;
wire [31:0] current_pc;
wire [31:0] instruction_out;

wire [5:0] alu_control;

wire lb;
wire mem_to_reg;
wire bneq_control;
wire beq_control;
wire bgeq_control;
wire blt_control;
wire jump;
wire sw;
wire lui_control;

wire beq;
wire bneq;
wire bge;
wire blt;

wire [31:0] imm_val;
wire [31:0] imm_val_branch;
wire [31:0] imm_val_lui;
wire [31:0] imm_val_jump;

wire [31:0] pc_plus4;

// PC + 4
assign pc_plus4 = pc + 32'd4;

// I-type immediate
assign imm_val =
    {{20{instruction_out[31]}}, instruction_out[31:20]};

// B-type immediate
assign imm_val_branch =
    {{19{instruction_out[31]}},
     instruction_out[31],
     instruction_out[7],
     instruction_out[30:25],
     instruction_out[11:8],
     1'b0};

// U-type immediate
assign imm_val_lui =
    {instruction_out[31:12], 12'b0};

// J-type immediate
assign imm_val_jump =
    {{11{instruction_out[31]}},
     instruction_out[31],
     instruction_out[19:12],
     instruction_out[20],
     instruction_out[30:21],
     1'b0};

// Instruction Fetch Unit
instruction_fetch_unit ifu(
    .clk(clk),
    .reset(reset),
    .imm_address(imm_val_branch),
    .imm_address_jump(imm_val_jump),
    .beq(beq),
    .bneq(bneq),
    .bge(bge),
    .blt(blt),
    .jump(jump),
    .pc(pc),
    .current_pc(current_pc)
);

// Instruction Memory
instruction_memory imu(
    .clk(clk),
    .pc(pc),
    .reset(reset),
    .instruction_code(instruction_out)
);

// Control Unit
control_unit cu(
    .reset(reset),
    .funct7(instruction_out[31:25]),
    .funct3(instruction_out[14:12]),
    .opcode(instruction_out[6:0]),
    .alu_control(alu_control),
    .lb(lb),
    .mem_to_reg(mem_to_reg),
    .bneq_control(bneq_control),
    .beq_control(beq_control),
    .bgeq_control(bgeq_control),
    .blt_control(blt_control),
    .jump(jump),
    .sw(sw),
    .lui_control(lui_control)
);

// Data Path
data_path dpu(
    .clk(clk),
    .rst(reset),
    .read_reg_num1(instruction_out[19:15]),
    .read_reg_num2(instruction_out[24:20]),
    .write_reg_num1(instruction_out[11:7]),
     .opcode(instruction_out[6:0]),
    .funct3(instruction_out[14:12]),

    .alu_control(alu_control),
    .imm_val(imm_val),
    .shamt(instruction_out[24:20]),

    .lb(lb),
    .sw(sw),
    .jump(jump),
    .lui_control(lui_control),

    .beq_control(beq_control),
    .bneq_control(bneq_control),
    .bgeq_control(bgeq_control),
    .blt_control(blt_control),

    .imm_val_lui(imm_val_lui),
    .pc_plus4(pc_plus4),

    .beq(beq),
    .bneq(bneq),
    .bge(bge),
    .blt(blt)
);

endmodule
