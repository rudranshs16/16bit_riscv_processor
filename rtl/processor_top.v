module processor_top(input wire clk, input wire reset, output wire [15:0] pc_out,
                     output wire [15:0] instruction_out, output wire [15:0] alu_result_out);
    wire [15:0] pc, next_pc, instruction, immediate;
    wire [3:0] opcode;
    wire [2:0] funct3, read_addr1, read_addr2;
    wire reg_write, mem_read, mem_write, alu_src_imm, mem_to_reg;
    wire branch_eq, branch_ne, jump, branch_taken, zero;
    wire [2:0] alu_control;
    wire [15:0] reg_data1, reg_data2, alu_operand_b, alu_result;
    wire [15:0] mem_read_data, writeback_data;

    pc program_counter(.clk(clk), .reset(reset), .next_pc(next_pc), .pc(pc));
    instruction_memory imem(.address(pc), .instruction(instruction));
    assign opcode = instruction[15:12];
    assign funct3 = instruction[2:0];
    assign read_addr1 = ((opcode == 4'b0011) || (opcode == 4'b0100) || (opcode == 4'b0101)) ? instruction[11:9] : instruction[8:6];
    assign read_addr2 = (opcode == 4'b0000) ? instruction[5:3] : instruction[8:6];

    control_unit control(.opcode(opcode), .funct3(funct3), .reg_write(reg_write),
        .mem_read(mem_read), .mem_write(mem_write), .alu_src_imm(alu_src_imm),
        .mem_to_reg(mem_to_reg), .branch_eq(branch_eq), .branch_ne(branch_ne),
        .jump(jump), .alu_control(alu_control));
    immediate_generator immgen(.instruction(instruction), .immediate(immediate));
    register_file rf(.clk(clk), .reset(reset), .reg_write(reg_write),
        .read_addr1(read_addr1), .read_addr2(read_addr2), .write_addr(instruction[11:9]),
        .write_data(writeback_data), .read_data1(reg_data1), .read_data2(reg_data2));
    assign alu_operand_b = alu_src_imm ? immediate : reg_data2;
    alu alu_unit(.operand_a(reg_data1), .operand_b(alu_operand_b),
        .alu_control(alu_control), .result(alu_result), .zero(zero));
    data_memory dmem(.clk(clk), .mem_read(mem_read), .mem_write(mem_write),
        .address(alu_result), .write_data(reg_data2), .read_data(mem_read_data));
    assign writeback_data = mem_to_reg ? mem_read_data : alu_result;
    branch_decision branch_check(.zero(zero), .branch_eq(branch_eq),
        .branch_ne(branch_ne), .branch_taken(branch_taken));
    next_pc_logic pc_logic(.pc(pc), .immediate(immediate),
        .branch_taken(branch_taken), .jump(jump), .next_pc(next_pc));

    assign pc_out = pc;
    assign instruction_out = instruction;
    assign alu_result_out = alu_result;
endmodule
