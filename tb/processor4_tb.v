`timescale 1ns/1ps

module processor4_tb;
    reg clk;
    reg reset;
    wire [3:0] out_port;
    wire halted;
    wire [3:0] accumulator_dbg;
    wire [3:0] pc_dbg;
    wire [15:0] registers_dbg;

    processor4 dut (
        .clk(clk),
        .reset(reset),
        .out_port(out_port),
        .halted(halted),
        .accumulator_dbg(accumulator_dbg),
        .pc_dbg(pc_dbg),
        .registers_dbg(registers_dbg)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("processor4.vcd");
        $dumpvars(0, processor4_tb);

        clk = 0;
        reset = 1;

        // Program: calculate 5 + 3, store intermediate values in registers,
        // write result to output, then halt.
        dut.instruction_memory[0] = 8'h15; // LDI 5
        dut.instruction_memory[1] = 8'h30; // STOR R0
        dut.instruction_memory[2] = 8'h13; // LDI 3
        dut.instruction_memory[3] = 8'h31; // STOR R1
        dut.instruction_memory[4] = 8'h20; // MOVR R0
        dut.instruction_memory[5] = 8'h41; // ADD R1
        dut.instruction_memory[6] = 8'hD0; // OUT
        dut.instruction_memory[7] = 8'hF0; // HLT

        #12 reset = 0;

        wait(halted == 1'b1);
        #1;
        if (out_port !== 4'h8) begin
            $display("FAIL: Expected output 8, received %h", out_port);
            $finish;
        end

        if (registers_dbg[3:0] !== 4'h5 || registers_dbg[7:4] !== 4'h3) begin
            $display("FAIL: Register values incorrect: %h", registers_dbg);
            $finish;
        end

        $display("PASS: 5 + 3 = %h", out_port);
        $display("ALL PROCESSOR TESTS PASSED");
        $finish;
    end
endmodule
