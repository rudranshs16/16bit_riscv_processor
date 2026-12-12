`timescale 1ns/1ps
module next_pc_logic_tb;
 reg [15:0] pc, immediate; reg branch_taken, jump; wire [15:0] next_pc;
 next_pc_logic uut(.pc(pc), .immediate(immediate), .branch_taken(branch_taken), .jump(jump), .next_pc(next_pc));
 initial begin
  pc=4; immediate=3; branch_taken=0; jump=0; #1; if(next_pc==5) $display("PASS sequential PC"); else $display("FAIL sequential PC");
  branch_taken=1; #1; if(next_pc==8) $display("PASS branch target"); else $display("FAIL branch target");
  branch_taken=0; jump=1; #1; if(next_pc==8) $display("PASS jump target"); else $display("FAIL jump target");
  $finish;
 end
endmodule
