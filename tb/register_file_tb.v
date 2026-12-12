`timescale 1ns/1ps
module register_file_tb;
 reg clk, reset, reg_write; reg [2:0] read_addr1, read_addr2, write_addr; reg [15:0] write_data;
 wire [15:0] read_data1, read_data2;
 register_file uut(.clk(clk), .reset(reset), .reg_write(reg_write), .read_addr1(read_addr1), .read_addr2(read_addr2), .write_addr(write_addr), .write_data(write_data), .read_data1(read_data1), .read_data2(read_data2));
 initial begin clk=0; forever #5 clk=~clk; end
 initial begin
  reset=1; reg_write=0; read_addr1=0; read_addr2=0; write_addr=0; write_data=0; #12; reset=0;
  reg_write=1; write_addr=3; write_data=16'h1234; @(posedge clk); #1;
  reg_write=0; read_addr1=3; read_addr2=0; #1;
  if(read_data1===16'h1234 && read_data2===0) $display("PASS register write/read and R0"); else $display("FAIL register file");
  reg_write=1; write_addr=0; write_data=16'hFFFF; @(posedge clk); #1; reg_write=0; read_addr1=0; #1;
  if(read_data1===0) $display("PASS R0 hardwired zero"); else $display("FAIL R0");
  $finish;
 end
endmodule
