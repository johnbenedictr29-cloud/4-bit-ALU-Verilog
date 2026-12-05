
`timescale 1ns / 1ps

module alu_tb;

reg [3:0] A, B;
reg [2:0] sel;

wire [3:0] result;
wire carry;

integer i, j, k;
integer expected_result;
integer expected_carry;
integer errors;

alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry(carry)
);

initial begin

    errors = 0;

    for (k = 0; k < 8; k = k + 1) begin
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin

                A = i;
                B = j;
                sel = k;

                #10;

                expected_carry = 0;

                case (k)

                    0: begin
                        expected_result = i + j;
                        expected_carry = (i + j) > 15;
                    end

                    1: begin
                        expected_result = (i - j) & 15;
                        expected_carry = (i < j);
                    end

                    2: begin
                        expected_result = (i + 1) & 15;
                        expected_carry = (i == 15);
                    end

                    3: begin
                        expected_result = (i - 1) & 15;
                        expected_carry = (i == 0);
                    end

                    4: expected_result = i & j;
                    5: expected_result = i | j;
                    6: expected_result = i ^ j;
                    7: expected_result = (~i) & 15;

                    default: expected_result = 0;

                endcase

                if (result !== expected_result[3:0] ||
                    carry !== expected_carry) begin

                    errors = errors + 1;

                    $display("FAIL: A=%d B=%d sel=%b",
                             A, B, sel);

                end

            end
        end
    end

    if (errors == 0)
        $display("ALL TESTS PASSED!");

    else
        $display("TEST FAILED. Errors = %d", errors);

    $finish;

end

endmodule

