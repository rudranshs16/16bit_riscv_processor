module register_file(input wire clk, input wire reset, input wire reg_write,
                     input wire [2:0] read_addr1, input wire [2:0] read_addr2,
                     input wire [2:0] write_addr, input wire [15:0] write_data,
                     output wire [15:0] read_data1, output wire [15:0] read_data2);
    reg [15:0] regs [0:7];
    integer i;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 8; i = i + 1) regs[i] <= 16'd0;
        end else if (reg_write && (write_addr != 3'b000)) begin
            regs[write_addr] <= write_data;
        end
    end
    assign read_data1 = (read_addr1 == 3'b000) ? 16'd0 : regs[read_addr1];
    assign read_data2 = (read_addr2 == 3'b000) ? 16'd0 : regs[read_addr2];
endmodule
