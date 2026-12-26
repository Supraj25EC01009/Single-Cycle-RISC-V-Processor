module top_tb();

    reg clk;
    reg reset;

    top_riscv dut(clk, reset);

    initial begin
        clk = 0;
    end

    always #10 clk = ~clk;

    initial begin
        reset = 1'b1;
        #105;
        reset = 1'b0;
        #500;
        $finish;
    end

    initial begin
        $monitor("Time=%0t | Reset=%b | PC=%h | Instruction=%h",
                 $time, reset, dut.pc, dut.instruction_out);
    end

endmodule