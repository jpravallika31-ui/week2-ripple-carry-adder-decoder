`timescale 1ns/1ps

module full_adder (
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire carry_out
);
    assign sum = a ^ b ^ cin;
    assign carry_out = (a & b) |
                       (b & cin) |
                       (a & cin);
endmodule

module ripple_carry_adder_4bit (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire c_in,
    output wire [3:0] SUM,
    output wire c_out
);
    wire [4:0] carry;
    assign carry[0] = c_in;
    assign c_out = carry[4];

    full_adder FA0 (
        .a(A[0]), .b(B[0]), .cin(carry[0]),
        .sum(SUM[0]), .carry_out(carry[1])
    );

    full_adder FA1 (
        .a(A[1]), .b(B[1]), .cin(carry[1]),
        .sum(SUM[1]), .carry_out(carry[2])
    );

    full_adder FA2 (
        .a(A[2]), .b(B[2]), .cin(carry[2]),
        .sum(SUM[2]), .carry_out(carry[3])
    );

    full_adder FA3 (
        .a(A[3]), .b(B[3]), .cin(carry[3]),
        .sum(SUM[3]), .carry_out(carry[4])
    );
endmodule

module decoder3to8 (
    input wire [2:0] in,
    input wire en,
    output reg [7:0] out
);
    always @(*) begin
        out = 8'b00000000;
        if (en) begin
            case (in)
                3'b000: out = 8'b00000001;
                3'b001: out = 8'b00000010;
                3'b010: out = 8'b00000100;
                3'b011: out = 8'b00001000;
                3'b100: out = 8'b00010000;
                3'b101: out = 8'b00100000;
                3'b110: out = 8'b01000000;
                3'b111: out = 8'b10000000;
                default: out = 8'b00000000;
            endcase
        end
    end
endmodule
