
module instruction_memory(
    input clk,
    input [31:0] pc,
    input reset,
    output [31:0] instruction_code
);

    reg [7:0] memory [0:108];
    integer i;

    initial begin

        // Clear memory
        for (i = 0; i <= 108; i = i + 1)
            memory[i] = 8'h00;

        // 0x00: ADD x6, x8, x9
        memory[3] = 8'h00;
        memory[2] = 8'h94;
        memory[1] = 8'h03;
        memory[0] = 8'h33;

        // 0x04: SUB x1, x2, x0
        memory[7] = 8'h40;
        memory[6] = 8'h01;
        memory[5] = 8'h00;
        memory[4] = 8'hB3;

        // 0x08: SLL
        memory[11] = 8'h00;
        memory[10] = 8'h20;
        memory[9] = 8'h91;
        memory[8] = 8'h33;

        // 0x0C: XOR
        memory[15] = 8'h00;
        memory[14] = 8'hC5;
        memory[13] = 8'h4A;
        memory[12] = 8'hB3;

        // 0x10: SRL
        memory[19] = 8'h00;
        memory[18] = 8'hC5;
        memory[17] = 8'h5A;
        memory[16] = 8'hB3;

        // 0x14: SRL
        memory[23] = 8'h01;
        memory[22] = 8'hBD;
        memory[21] = 8'h5F;
        memory[20] = 8'h33;

        // 0x18: OR
        memory[27] = 8'h00;
        memory[26] = 8'hD6;
        memory[25] = 8'h7F;
        memory[24] = 8'hB3;

        // 0x1C: AND
        memory[31] = 8'h00;
        memory[30] = 8'hF7;
        memory[29] = 8'h78;
        memory[28] = 8'hB3;

        // 0x20: ADDI x10, x1, 10
        memory[35] = 8'h00;
        memory[34] = 8'hA0;
        memory[33] = 8'h85;
        memory[32] = 8'h13;

        // 0x24: SLLI
        memory[39] = 8'h00;
        memory[38] = 8'h41;
        memory[37] = 8'h93;
        memory[36] = 8'h13;

        // 0x28: XORI x7, x5, 3
        memory[43] = 8'h00;
        memory[42] = 8'h32;
        memory[41] = 8'hC3;
        memory[40] = 8'h93;

        // 0x2C: SLTI
        memory[47] = 8'h00;
        memory[46] = 8'hA1;
        memory[45] = 8'h20;
        memory[44] = 8'h93;

        // 0x30: SRLI
        memory[51] = 8'h00;
        memory[50] = 8'h31;
        memory[49] = 8'h50;
        memory[48] = 8'h93;

        // 0x34: ORI
        memory[55] = 8'h00;
        memory[54] = 8'hF1;
        memory[53] = 8'h60;
        memory[52] = 8'h93;

        // 0x38: ANDI
        memory[59] = 8'h00;
        memory[58] = 8'hF1;
        memory[57] = 8'h70;
        memory[56] = 8'h93;

        // 0x3C: LW x5, 4(x6)
        memory[63] = 8'h00;
        memory[62] = 8'h43;
        memory[61] = 8'h22;
        memory[60] = 8'h83;

        // 0x40: SW x7, 4(x6)
        memory[67] = 8'h00;
        memory[66] = 8'h73;
        memory[65] = 8'h22;
        memory[64] = 8'h23;

        // 0x44: BEQ x0, x10, +4
        // Not taken because x10 = 10
        memory[71] = 8'h00;
        memory[70] = 8'h00;
        memory[69] = 8'h02;
        memory[68] = 8'h63;

        // 0x48: BNE x0, x0, +4
        // Not taken because both registers are zero
        memory[75] = 8'h00;
        memory[74] = 8'hA0;
        memory[73] = 8'h12;
        memory[72] = 8'h63;

        // 0x4C: NOP
        memory[79] = 8'h00;
        memory[78] = 8'h00;
        memory[77] = 8'h00;
        memory[76] = 8'h13;

        // 0x50: BGE x0, x10, +4
        // Not taken because 0 is not >= 10
        memory[83] = 8'h00;
        memory[82] = 8'h00;
        memory[81] = 8'h52;
        memory[80] = 8'h63;

        // 0x54: BLT x10, x0, +4
        // Not taken because 10 is not < 0
        memory[87] = 8'h00;
        memory[86] = 8'hA0;
        memory[85] = 8'h42;
        memory[84] = 8'h63;

        // 0x58: LUI x5, 0x12345
        memory[91] = 8'h12;
        memory[90] = 8'h34;
        memory[89] = 8'h52;
        memory[88] = 8'hB7;

        // 0x5C: JAL x1, +8
        memory[95] = 8'h00;
        memory[94] = 8'h80;
        memory[93] = 8'h00;
        memory[92] = 8'hEF;

        // 0x60: NOP
        memory[99] = 8'h00;
        memory[98] = 8'h00;
        memory[97] = 8'h00;
        memory[96] = 8'h13;

        // 0x64: JAL x0, 0 (infinite loop)
        memory[103] = 8'h00;
        memory[102] = 8'h00;
        memory[101] = 8'h00;
        memory[100] = 8'h6F;

        $display("INSTRUCTION MEMORY INITIALIZED");

    end

    // Little-endian instruction fetch
    assign instruction_code = {
        memory[pc + 3],
        memory[pc + 2],
        memory[pc + 1],
        memory[pc]
    };

endmodule
