`timescale 1ns/1ps

module alu4(
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] operation,
    output reg  [3:0] result,
    output wire       zero,
    output reg        carry
);
    localparam [2:0] ALU_ADD = 3'd0;
    localparam [2:0] ALU_SUB = 3'd1;
    localparam [2:0] ALU_AND = 3'd2;
    localparam [2:0] ALU_OR  = 3'd3;
    localparam [2:0] ALU_XOR = 3'd4;
    localparam [2:0] ALU_NOT = 3'd5;
    localparam [2:0] ALU_PASS= 3'd6;

    reg [4:0] temp;

    always @(*) begin
        result = 4'h0;
        carry  = 1'b0;
        temp   = 5'h00;
        case (operation)
            ALU_ADD: begin
                temp   = {1'b0, a} + {1'b0, b};
                result = temp[3:0];
                carry  = temp[4];
            end
            ALU_SUB: begin
                result = a - b;
                carry  = (a >= b); // carry=1 means no borrow
            end
            ALU_AND: result = a & b;
            ALU_OR : result = a | b;
            ALU_XOR: result = a ^ b;
            ALU_NOT: result = ~a;
            ALU_PASS: result = b;
            default: result = 4'h0;
        endcase
    end

    assign zero = (result == 4'h0);
endmodule
