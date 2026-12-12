module alu(input wire [15:0] operand_a, input wire [15:0] operand_b,
           input wire [2:0] alu_control, output reg [15:0] result, output wire zero);
    always @(*) begin
        case (alu_control)
            3'b000: result = operand_a + operand_b; // ADD
            3'b001: result = operand_a - operand_b; // SUB
            3'b010: result = operand_a & operand_b; // AND
            3'b011: result = operand_a | operand_b; // OR
            3'b100: result = operand_a ^ operand_b; // XOR
            3'b101: result = operand_a << operand_b[3:0]; // SLL
            3'b110: result = operand_a >> operand_b[3:0]; // SRL
            3'b111: result = ($signed(operand_a) < $signed(operand_b)) ? 16'd1 : 16'd0; // SLT
            default: result = 16'd0;
        endcase
    end
    assign zero = (result == 16'd0);
endmodule
