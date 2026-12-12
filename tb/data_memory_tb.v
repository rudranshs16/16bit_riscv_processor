`timescale 1ns/1ps
module data_memory_tb;
 reg clk, mem_read, mem_write; reg [15:0] address, write_data; wire [15:0] read_data;
 data_memory uut(.clk(clk), .mem_read(mem_read), .mem_write(mem_write), .address(address), .write_data(write_data), .read_data(read_data));
 initial begin clk=0; forever #5 clk=~clk; end
 initial begin
  address=16'd7; write_data=16'hBEEF; mem_read=0; mem_write=1;
  @(posedge clk); #1; mem_write=0; mem_read=1; #1;
  if(read_data===16'hBEEF) $display("PASS DMEM write/read"); else $display("FAIL DMEM got %h",read_data);
  $finish;
 end
endmodule
