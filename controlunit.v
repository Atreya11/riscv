module control_unit (
    input  wire [6:0] opcode,
    output reg        RegWrite,
    output reg        ALUSrc,
    output reg        MemRead,
    output reg        MemWrite,
    output reg        Branch,
    output reg [1:0]  ALUOp
);

    always @(*) begin
        //control signals
        RegWrite  = 1'b0;
        ALUSrc    = 1'b0;
        MemRead   = 1'b0;
        MemWrite  = 1'b0;
        Branch    = 1'b0;
        ALUOp     = 2'b00;

        case (opcode)

            // I-TYPE (addi)
            7'b0010011: begin
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
                ALUOp    = 2'b00; // ADD
            end

            // ---------------- I-TYPE (lw)
            7'b0000011: begin
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
                MemRead  = 1'b1;
                ALUOp    = 2'b00; // ADD (address calc)
            end

            // ---------------- S-TYPE (sw)
            7'b0100011: begin
                ALUSrc   = 1'b1;
                MemWrite = 1'b1;
                ALUOp    = 2'b00; // ADD (address calc)
            end

            // ---------------- B-TYPE (beq)
            7'b1100011: begin
                Branch = 1'b1;
                ALUOp  = 2'b01; // SUB (compare)
            end
            
7'b0110011: begin // R-type
RegWrite = 1;
ALUSrc   = 0;
ALUOp= 2'b10;
end


            // ---------------- DEFAULT
            default: begin
                // keep defaults
            end

        endcase
    end

endmodule
