module next_pc_logic(input wire [15:0] pc, input wire [15:0] immediate,
                     input wire branch_taken, input wire jump,
                     output wire [15:0] next_pc);
    wire [15:0] sequential_pc;
    wire [15:0] target_pc;
    assign sequential_pc = pc + 16'd1;
    assign target_pc = sequential_pc + immediate;
    assign next_pc = jump ? target_pc : (branch_taken ? target_pc : sequential_pc);
endmodule
