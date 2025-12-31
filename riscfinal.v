module riscfinal (
    input wire clk,
    input wire reset
);

    // ---------- Wires ----------
    wire [31:0] pc;
    wire [31:0] next_pc;
    wire [31:0] instruction;

    wire [31:0] rs1_data, rs2_data;
    wire [31:0] alu_result;
    wire [31:0] mem_data;
    wire [31:0] wb_data;

    wire [1:0] alu_ctrl;
    wire reg_write;
    wire alusrc;
    wire mem_read;
    wire mem_write;
    wire branch;

    wire [4:0] rd, rs1, rs2;

    wire [31:0] imm_ext;

    // ---------- Decode ----------
    assign rd  = instruction[11:7];
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];

    // ---------- Immediate Generator ----------
    immgen IMM (
        .instruction(instruction),
        .imm_out(imm_ext)
    );

    // ---------- ALU MUX ----------
    wire [31:0] alu_input2 = (alusrc) ? imm_ext : rs2_data;

    // ---------- Program Counter ----------
    wire branch_taken;
    assign branch_taken = branch & (alu_result == 0);
    assign next_pc = (branch_taken) ? pc + imm_ext : pc + 4;

    programcounter PC_inst (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .pcnx(next_pc)
    );

    // ---------- Instruction Memory ----------
    instruction_memory IM_inst (
        .pc(pc),
        .instruction(instruction)
    );

    // ---------- Control Unit ----------
    control_unit CU_inst (
        .opcode(instruction[6:0]),
        .RegWrite(reg_write),
        
        .ALUSrc(alusrc),
        .MemRead(mem_read),
        .MemWrite(mem_write),
        .Branch(branch),
        .ALUOp(alu_ctrl)
    );

    // ---------- Register File ----------
    regfile RF_inst (
        .clk(clk),
        .reset(reset),
        .we(reg_write),
        .readadd1(rs1),
        .readadd2(rs2),
        .wradd(rd),
        .wd(wb_data),
        .outread(rs1_data),
        .outread1(rs2_data)
    );

    // ---------- ALU ----------
    alu ALU_inst (
        .A(rs1_data),
        .B(alu_input2),
        .alu_ctrl(alu_ctrl),    
        .result(alu_result)
    );

    // ---------- Data Memory ----------
    datamem DM_inst (
        .clk(clk),
        .addr(alu_result),
        .write_data(rs2_data),
        .mem_write(mem_write),
        .mem_read(mem_read),
        .read_data(mem_data)
    );

    // ---------- Write Back MUX ----------
    assign wb_data = (mem_read) ? mem_data : alu_result;

endmodule
