`timescale 1ns/1ps
module pc_tb;
 reg clk, reset; reg [15:0] next_pc; wire [15:0] pc;
 pc uut(.clk(clk), .reset(reset), .next_pc(next_pc), .pc(pc));
 initial begin clk=0; forever #5 clk=~clk; end
 initial begin
  reset=1; next_pc=0; #12;
  if(pc===0) $display("PASS PC reset"); else $display("FAIL PC reset");
  reset=0; next_pc=1; #10;
  if(pc===1) $display("PASS PC=1"); else $display("FAIL PC=1 got %0d",pc);
  next_pc=16'd10; #10;
  if(pc===10) $display("PASS PC=10"); else $display("FAIL PC=10 got %0d",pc);
  $finish;
 end
endmodule
