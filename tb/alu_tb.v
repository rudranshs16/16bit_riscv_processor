`timescale 1ns/1ps
module alu_tb;
 reg [15:0] a,b; reg [2:0] alu_control; wire [15:0] result; wire zero;
 alu uut(.operand_a(a), .operand_b(b), .alu_control(alu_control), .result(result), .zero(zero));
 initial begin
  a=12; b=3; alu_control=0; #1; if(result==15) $display("PASS ADD"); else $display("FAIL ADD");
  alu_control=1; #1; if(result==9) $display("PASS SUB"); else $display("FAIL SUB");
  alu_control=2; #1; if(result==(12&3)) $display("PASS AND"); else $display("FAIL AND");
  alu_control=3; #1; if(result==(12|3)) $display("PASS OR"); else $display("FAIL OR");
  alu_control=4; #1; if(result==(12^3)) $display("PASS XOR"); else $display("FAIL XOR");
  alu_control=5; #1; if(result==96) $display("PASS SLL"); else $display("FAIL SLL");
  alu_control=6; #1; if(result==1) $display("PASS SRL"); else $display("FAIL SRL");
  a=2; b=5; alu_control=7; #1; if(result==1) $display("PASS SLT"); else $display("FAIL SLT");
  a=5; b=5; alu_control=1; #1; if(zero) $display("PASS ZERO flag"); else $display("FAIL ZERO flag");
  $finish;
 end
endmodule
