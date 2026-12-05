
module alu (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] sel,
    output reg [3:0] result,
    output reg carry
);

always @(*) begin

    result = 4'b0000;
    carry  = 1'b0;

    case (sel)

        // 000 - Addition
        3'b000: begin
            {carry, result} = {1'b0, A} + {1'b0, B};
        end

        // 001 - Subtraction
        3'b001: begin
            result = A - B;
            carry = (A < B);
        end

        // 010 - Increment
        3'b010: begin
            result = A + 1'b1;
            carry = (A == 4'b1111);
        end

        // 011 - Decrement
        3'b011: begin
            result = A - 1'b1;
            carry = (A == 4'b0000);
        end

        // 100 - AND
        3'b100: begin
            result = A & B;
        end

        // 101 - OR
        3'b101: begin
            result = A | B;
        end

        // 110 - XOR
        3'b110: begin
            result = A ^ B;
        end

        // 111 - NOT
        3'b111: begin
            result = ~A;
        end

        default: begin
            result = 4'b0000;
            carry = 1'b0;
        end

    endcase

end

endmodule

