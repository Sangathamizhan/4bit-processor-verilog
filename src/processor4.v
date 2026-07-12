`timescale 1ns/1ps

module processor4(
    input  wire       clk,
    input  wire       reset,
    output reg  [3:0] out_port,
    output reg        halted,
    output wire [3:0] accumulator_dbg,
    output wire [3:0] pc_dbg,
    output wire [15:0] registers_dbg
);
    // Instruction format: [7:4] opcode, [3:0] operand
    localparam [3:0] OP_NOP   = 4'h0;
    localparam [3:0] OP_LDI   = 4'h1;
    localparam [3:0] OP_MOVR  = 4'h2;
    localparam [3:0] OP_STOR  = 4'h3;
    localparam [3:0] OP_ADD   = 4'h4;
    localparam [3:0] OP_SUB   = 4'h5;
    localparam [3:0] OP_AND   = 4'h6;
    localparam [3:0] OP_OR    = 4'h7;
    localparam [3:0] OP_XOR   = 4'h8;
    localparam [3:0] OP_LOAD  = 4'h9;
    localparam [3:0] OP_STORE = 4'hA;
    localparam [3:0] OP_JMP   = 4'hB;
    localparam [3:0] OP_JZ    = 4'hC;
    localparam [3:0] OP_OUT   = 4'hD;
    localparam [3:0] OP_NOT   = 4'hE;
    localparam [3:0] OP_HLT   = 4'hF;

    localparam [2:0] ALU_ADD  = 3'd0;
    localparam [2:0] ALU_SUB  = 3'd1;
    localparam [2:0] ALU_AND  = 3'd2;
    localparam [2:0] ALU_OR   = 3'd3;
    localparam [2:0] ALU_XOR  = 3'd4;
    localparam [2:0] ALU_NOT  = 3'd5;

    reg [3:0] pc;
    reg [3:0] accumulator;
    reg [7:0] instruction_memory [0:15];
    reg [3:0] data_memory [0:15];

    wire [7:0] instruction = instruction_memory[pc];
    wire [3:0] opcode      = instruction[7:4];
    wire [3:0] operand     = instruction[3:0];

    reg        reg_write_enable;
    wire [3:0] reg_read_data;
    reg  [2:0] alu_operation;
    wire [3:0] alu_result;
    wire       alu_zero;
    wire       alu_carry;

    integer i;

    register_file rf (
        .clk(clk),
        .reset(reset),
        .write_enable(reg_write_enable),
        .address(operand[1:0]),
        .write_data(accumulator),
        .read_data(reg_read_data),
        .debug_flat(registers_dbg)
    );

    alu4 alu (
        .a(accumulator),
        .b(reg_read_data),
        .operation(alu_operation),
        .result(alu_result),
        .zero(alu_zero),
        .carry(alu_carry)
    );

    assign accumulator_dbg = accumulator;
    assign pc_dbg = pc;

    always @(*) begin
        case (opcode)
            OP_ADD: alu_operation = ALU_ADD;
            OP_SUB: alu_operation = ALU_SUB;
            OP_AND: alu_operation = ALU_AND;
            OP_OR : alu_operation = ALU_OR;
            OP_XOR: alu_operation = ALU_XOR;
            OP_NOT: alu_operation = ALU_NOT;
            default: alu_operation = ALU_ADD;
        endcase
    end

    always @(*) begin
        reg_write_enable = (!halted && opcode == OP_STOR);
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc          <= 4'h0;
            accumulator <= 4'h0;
            out_port    <= 4'h0;
            halted      <= 1'b0;
            for (i = 0; i < 16; i = i + 1)
                data_memory[i] <= 4'h0;
        end else if (!halted) begin
            // Default next instruction.
            pc <= pc + 1'b1;

            case (opcode)
                OP_NOP:   accumulator <= accumulator;
                OP_LDI:   accumulator <= operand;
                OP_MOVR:  accumulator <= reg_read_data;
                OP_STOR:  accumulator <= accumulator; // RF writes on this edge
                OP_ADD,
                OP_SUB,
                OP_AND,
                OP_OR,
                OP_XOR,
                OP_NOT:   accumulator <= alu_result;
                OP_LOAD:  accumulator <= data_memory[operand];
                OP_STORE: data_memory[operand] <= accumulator;
                OP_JMP:   pc <= operand;
                OP_JZ:    if (accumulator == 4'h0) pc <= operand;
                OP_OUT:   out_port <= accumulator;
                OP_HLT:   halted <= 1'b1;
                default:  halted <= 1'b1;
            endcase
        end
    end
endmodule
