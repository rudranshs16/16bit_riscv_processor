`timescale 1ns/1ps
module instruction_memory_tb;
 reg [15:0] address; wire [15:0] instruction;
 instruction_memory uut(.address(address), .instruction(instruction));
 initial begin
  uut.mem[0]=16'h1234; uut.mem[5]=16'hABCD;
  address=0; #1; if(instruction===16'h1234) $display("PASS IMEM address 0"); else $display("FAIL IMEM 0");
  address=5; #1; if(instruction===16'hABCD) $display("PASS IMEM address 5"); else $display("FAIL IMEM 5");
  $finish;
 end
endmodule
