
`timescale 1ns/1ps

module tb_week2;

    reg [3:0] A, B;
    reg c_in;
    wire [3:0] SUM;
    wire c_out;

    reg [2:0] dec_in;
    reg en;
    wire [7:0] dec_out;

    integer i, j, k;
    integer errors;

    reg [4:0] expected_sum;
    reg [7:0] expected_dec;

    // Ripple Carry Adder
    ripple_carry_adder_4bit RCA (
        .A(A),
        .B(B),
        .c_in(c_in),
        .SUM(SUM),
        .c_out(c_out)
    );

    // 3-to-8 Decoder
    decoder3to8 DEC (
        .in(dec_in),
        .en(en),
        .out(dec_out)
    );

    initial begin

        errors = 0;

        $dumpfile("week2.vcd");
        $dumpvars(0, tb_week2);

        $display("Testing Ripple Carry Adder");

        // Test all 512 Adder combinations
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin

                    A = i;
                    B = j;
                    c_in = k;

                    #5;

expected_sum = {1'b0, A} + {1'b0, B} + c_in;

                    if ({c_out, SUM} !== expected_sum) begin
                        $display("FAIL ADDER: A=%d B=%d Cin=%b",
                                 A, B, c_in);
                        errors = errors + 1;
                    end

                end
            end
        end

        $display("Adder: 512 combinations checked");

        // Test all 16 Decoder combinations
        $display("Testing 3-to-8 Decoder");

        for (i = 0; i < 16; i = i + 1) begin

            en = i / 8;
            dec_in = i % 8;

            #5;

            expected_dec = 8'b00000000;

            if (en == 1) begin
                expected_dec = 8'b00000001 << dec_in;
            end

            if (dec_out !== expected_dec) begin
                $display("FAIL DECODER: en=%b input=%b",
                         en, dec_in);
                errors = errors + 1;
            end

        end

        $display("Decoder: 16 combinations checked");

        // Final result
        if (errors == 0) begin
            $display("PASS: All tests passed!");
            $display("Adder: 512 combinations PASS");
            $display("Decoder: 16 combinations PASS");
        end
        else begin
            $display("FAIL: %0d errors found", errors);
        end

        $finish;

    end

endmodule
