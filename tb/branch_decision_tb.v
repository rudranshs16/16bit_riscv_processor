`timescale 1ns/1ps
module branch_decision_tb;
 reg zero, branch_eq, branch_ne; wire branch_taken;
 branch_decision uut(.zero(zero), .branch_eq(branch_eq), .branch_ne(branch_ne), .branch_taken(branch_taken));
 initial begin
  zero=1; branch_eq=1; branch_ne=0; #1; if(branch_taken) $display("PASS BEQ taken"); else $display("FAIL BEQ");
  zero=0; branch_eq=1; #1; if(!branch_taken) $display("PASS BEQ not taken"); else $display("FAIL BEQ not taken");
  zero=0; branch_eq=0; branch_ne=1; #1; if(branch_taken) $display("PASS BNE taken"); else $display("FAIL BNE");
  $finish;
 end
endmodule
