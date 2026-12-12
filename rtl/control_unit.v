module control_unit(input wire [3:0] opcode, input wire [2:0] funct3,
                    output reg reg_write, output reg mem_read, output reg mem_write,
                    output reg alu_src_imm, output reg mem_to_reg,
                    output reg branch_eq, output reg branch_ne, output reg jump,
                    output reg [2:0] alu_control);
    always @(*) begin
        reg_write = 0; mem_read = 0; mem_write = 0; alu_src_imm = 0;
        mem_to_reg = 0; branch_eq = 0; branch_ne = 0; jump = 0;
        alu_control = 3'b000;
        case (opcode)
            4'b0000: begin reg_write = 1; alu_control = funct3; end // R-type
            4'b0001: begin reg_write = 1; alu_src_imm = 1; alu_control = 3'b000; end // ADDI
            4'b0010: begin reg_write = 1; mem_read = 1; alu_src_imm = 1; mem_to_reg = 1; alu_control = 3'b000; end // LW
            4'b0011: begin mem_write = 1; alu_src_imm = 1; alu_control = 3'b000; end // SW
            4'b0100: begin branch_eq = 1; alu_control = 3'b001; end // BEQ
            4'b0101: begin branch_ne = 1; alu_control = 3'b001; end // BNE
            4'b0110: begin jump = 1; end // JUMP
            default: begin end
        endcase
    end
endmodule
