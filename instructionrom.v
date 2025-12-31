module instruction_memory(
    input  wire [31:0] pc,
    output wire [31:0] instruction
);

    reg [31:0] instr_mem [0:255];
    integer i;

    initial begin
        // Initialize memory with NOPs
        for (i = 0; i < 256; i = i + 1)
            instr_mem[i] = 32'h00000013; // NOP

        // Program
        instr_mem[0] = 32'h002081b3; // add
        instr_mem[1] = 32'h402081b3; // sub
        instr_mem[2] = 32'h403181b3; // ?
        instr_mem[3] = 32'h00A10193; // addi
    end

    assign instruction = instr_mem[pc[9:2]];

endmodule
