`timescale 1ns/1ps

module register_file(
    input  wire       clk,
    input  wire       reset,
    input  wire       write_enable,
    input  wire [1:0] address,
    input  wire [3:0] write_data,
    output wire [3:0] read_data,
    output wire [15:0] debug_flat
);
    reg [3:0] registers [0:3];
    integer i;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 4; i = i + 1)
                registers[i] <= 4'h0;
        end else if (write_enable) begin
            registers[address] <= write_data;
        end
    end

    assign read_data = registers[address];
    assign debug_flat = {registers[3], registers[2], registers[1], registers[0]};
endmodule
