module branch_decision(input wire zero, input wire branch_eq, input wire branch_ne,
                       output wire branch_taken);
    assign branch_taken = (branch_eq && zero) || (branch_ne && !zero);
endmodule
