module immediate_generator(input wire [15:0] instruction, output reg [15:0] immediate);
    wire [3:0] opcode;
    assign opcode = instruction[15:12];
    always @(*) begin
        case (opcode)
            4'b0001, 4'b0010, 4'b0011, 4'b0100, 4'b0101:
                immediate = {{10{instruction[5]}}, instruction[5:0]};
            4'b0110: immediate = {{4{instruction[11]}}, instruction[11:0]};
            default: immediate = 16'd0;
        endcase
    end
endmodule
