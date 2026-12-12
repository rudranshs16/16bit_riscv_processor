`timescale 1ns/1ps
module processor_top_tb;
 reg clk, reset; wire [15:0] pc_out, instruction_out, alu_result_out;
 processor_top dut(.clk(clk), .reset(reset), .pc_out(pc_out), .instruction_out(instruction_out), .alu_result_out(alu_result_out));
 initial begin clk=0; forever #5 clk=~clk; end
 initial begin
  // Program: R1=5; R2=3; R3=R1+R2; MEM[0]=R3; R4=MEM[0]
  dut.imem.mem[0] = 16'h1205; // ADDI R1,R0,5
  dut.imem.mem[1] = 16'h1403; // ADDI R2,R0,3
  dut.imem.mem[2] = 16'h0650; // ADD R3,R1,R2
  dut.imem.mem[3] = 16'h30C0; // SW R3,0(R0)
  dut.imem.mem[4] = 16'h2800; // LW R4,0(R0)
  dut.imem.mem[5] = 16'h6000; // JUMP offset 0 (stay at following PC)
  reset=1; #12; reset=0;
  repeat (5) @(posedge clk);
  #1;
  if (dut.rf.regs[1] == 5 && dut.rf.regs[2] == 3 && dut.rf.regs[3] == 8 && dut.dmem.mem[0] == 8 && dut.rf.regs[4] == 8)
    $display("PASS processor basic program");
  else begin
    $display("FAIL processor: R1=%0d R2=%0d R3=%0d MEM0=%0d R4=%0d", dut.rf.regs[1], dut.rf.regs[2], dut.rf.regs[3], dut.dmem.mem[0], dut.rf.regs[4]);
  end
  $finish;
 end
endmodule
