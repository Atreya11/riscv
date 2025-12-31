module alu (
    input  wire [31:0] A,        // Operand 1
    input  wire [31:0] B,        // Operand 2
    input  wire [1:0]  alu_ctrl, // Control from control unit
    output reg  [31:0] result,   // ALU result
    output wire        zero      // 1 if result == 0
);

    always @(*) begin
        case (alu_ctrl)
            4'b0000: result = A + B;   // ADD
            4'b0001: result = A - B;   // SUB
            4'b0010: result = A & B;   // AND
            4'b0011: result = A | B;   // OR
            4'b0100: result = A ^ B;   // XOR
            default: result = 32'b0;
        endcase
    end

    assign zero = (result == 32'b0);

endmodule

