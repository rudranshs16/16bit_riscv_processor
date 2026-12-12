module data_memory(input wire clk, input wire mem_read, input wire mem_write,
                   input wire [15:0] address, input wire [15:0] write_data,
                   output wire [15:0] read_data);
    reg [15:0] mem [0:511];
    integer i;
    initial begin
        for (i = 0; i < 512; i = i + 1) mem[i] = 16'd0;
    end
    assign read_data = mem_read ? mem[address[8:0]] : 16'd0;
    always @(posedge clk) begin
        if (mem_write) mem[address[8:0]] <= write_data;
    end
endmodule
