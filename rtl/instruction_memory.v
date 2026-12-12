module instruction_memory(input wire [15:0] address, output wire [15:0] instruction);
    reg [15:0] mem [0:511];
    integer i;
    initial begin
        for (i = 0; i < 512; i = i + 1) mem[i] = 16'd0;
    end
    assign instruction = mem[address[8:0]];
endmodule
