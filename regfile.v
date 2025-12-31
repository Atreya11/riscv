module regfile(
    input  wire        clk,
    input  wire        reset,
    input  wire        we,
    input  wire [4:0]  readadd1,
    input  wire [4:0]  readadd2,
    input  wire [4:0]  wradd,
    input  wire [31:0] wd,
    output wire [31:0] outread,
    output wire [31:0] outread1
);

    reg [31:0] regs [0:31];
    integer i;

    // ---------- WRITE / RESET ----------
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'b0;

            // Optional test values
            
        end
        else if (we && wradd != 0) begin
            regs[wradd] <= wd;
        end
    end

    // ---------- READ (ASYNC) ----------
    assign outread  = (readadd1 == 0) ? 32'b0 : regs[readadd1];
    assign outread1 = (readadd2 == 0) ? 32'b0 : regs[readadd2];

endmodule
