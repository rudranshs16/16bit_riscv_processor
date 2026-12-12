`timescale 1ns/1ps
module immediate_generator_tb;
 reg [15:0] instruction; wire [15:0] immediate;
 immediate_generator uut(.instruction(instruction), .immediate(immediate));
 initial begin
  instruction=16'h1001; #1; if(immediate===16'd1) $display("PASS positive imm6"); else $display("FAIL positive imm6 %h",immediate);
  instruction=16'h103F; #1; if(immediate===16'hFFFF) $display("PASS negative imm6"); else $display("FAIL negative imm6 %h",immediate);
  instruction=16'h6FFF; #1; if(immediate===16'hFFFF) $display("PASS negative imm12"); else $display("FAIL negative imm12 %h",immediate);
  $finish;
 end
endmodule
