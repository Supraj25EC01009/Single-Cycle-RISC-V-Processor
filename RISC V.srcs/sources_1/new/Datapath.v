
module data_path(
    input clk,
    input rst,

    input [4:0] read_reg_num1,
    input [4:0] read_reg_num2,
    input [4:0] write_reg_num1,

    input [6:0] opcode,
    input [2:0] funct3,

    input [5:0] alu_control,
    input [31:0] imm_val,
    input [4:0] shamt,

    input lb,
    input sw,
    input jump,
    input lui_control,

    input beq_control,
    input bneq_control,
    input bgeq_control,
    input blt_control,

    input [31:0] imm_val_lui,
    input [31:0] pc_plus4,

    output beq,
    output bneq,
    output bge,
    output blt
);

wire [31:0] read_data1;
wire [31:0] read_data2;
wire [31:0] alu_src2;
wire [31:0] alu_result;
wire [31:0] memory_data;
wire [31:0] write_back_data;

wire reg_write;

wire [4:0] memory_addr;

// Register write enable
assign reg_write =
    (opcode == 7'b0110011) ||
    (opcode == 7'b0010011) ||
    (opcode == 7'b0000011) ||
    (opcode == 7'b0110111) ||
    (opcode == 7'b1101111);

// Select second ALU operand
assign alu_src2 =
    (opcode == 7'b0110011 || opcode == 7'b1100011)
    ? read_data2 : imm_val;

// Data memory word address
assign memory_addr = alu_result[6:2];

// Register file
register_file rfu(
    .clk(clk),
    .rst(rst),
    .read_reg_num1(read_reg_num1),
    .read_reg_num2(read_reg_num2),
    .write_reg_num1(write_reg_num1),
    .write_data(write_back_data),
    .reg_write(reg_write),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// ALU
alu alu_unit(
    .src1(read_data1),
    .src2(alu_src2),
    .alu_control(alu_control),
    .imm_val_r(imm_val),
    .shamt(shamt),
    .result(alu_result)
);

// Data memory
data_memory dmu(
    .clk(clk),
    .rst(rst),
    .wr_addr(memory_addr),
    .wr_data(read_data2),
    .sw(sw),
    .rd_addr(memory_addr),
    .data_out(memory_data)
);

// Write-back selection
assign write_back_data =
    jump        ? pc_plus4 :
    lui_control ? imm_val_lui :
    lb          ? memory_data :
                  alu_result;

// Branch decisions
assign beq =
    beq_control && (read_data1 == read_data2);

assign bneq =
    bneq_control && (read_data1 != read_data2);

assign blt =
    blt_control && ($signed(read_data1) < $signed(read_data2));

assign bge =
    bgeq_control && ($signed(read_data1) >= $signed(read_data2));

endmodule
