`timescale 1ns/1ps
module control_unit_tb;
 reg [3:0] opcode; reg [2:0] funct3;
 wire reg_write, mem_read, mem_write, alu_src_imm, mem_to_reg, branch_eq, branch_ne, jump;
 wire [2:0] alu_control;
 control_unit uut(.opcode(opcode), .funct3(funct3), .reg_write(reg_write), .mem_read(mem_read), .mem_write(mem_write), .alu_src_imm(alu_src_imm), .mem_to_reg(mem_to_reg), .branch_eq(branch_eq), .branch_ne(branch_ne), .jump(jump), .alu_control(alu_control));
 initial begin
  opcode=0; funct3=3'b100; #1; if(reg_write && alu_control==3'b100) $display("PASS R-type decode"); else $display("FAIL R-type");
  opcode=2; #1; if(reg_write && mem_read && mem_to_reg && alu_src_imm) $display("PASS LW decode"); else $display("FAIL LW");
  opcode=3; #1; if(mem_write && alu_src_imm && !reg_write) $display("PASS SW decode"); else $display("FAIL SW");
  opcode=4; #1; if(branch_eq) $display("PASS BEQ decode"); else $display("FAIL BEQ");
  opcode=6; #1; if(jump) $display("PASS JUMP decode"); else $display("FAIL JUMP");
  $finish;
 end
endmodule
