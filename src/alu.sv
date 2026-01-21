/*******************************************************/
/* ECE 327/627: Digital Hardware Systems - Winter 2026 */
/* Lab 1 - Part 3                                      */
/* Shift-Left, Add, Subract ALU module                 */
/*******************************************************/

module alu # (
    parameter DATAW = 32 // Bitwidth of ALU operands
)(
    input  clk,                   // Input clock signal
    input  rstn,                  // Active-low reset signal
    input  [DATAW-1:0] i_dataa,   // First operand (A)
    input  [DATAW-1:0] i_datab,   // Second operand (B)
    input  [1:0] i_op,            // Operation code (00: A+B, 01: A-B, 10: A*B, 11: A^2)
    output [DATAW-1:0] o_result   // ALU output
);

// Remember that you are required to register all inputs and outputs of the ALU and use 
// the adder/subtractor module you implemented in Part 2 of this lab.

/******* Your code starts here *******/

 reg [DATAW-1:0] a_r, b_r;
    reg [1:0]       op_r;
    reg [DATAW-1:0] o_r;

    wire            addsub_op;
    wire [DATAW-1:0] addsub_res;
    wire [DATAW-1:0] mul_res;
    wire [DATAW-1:0] sq_res;

    assign addsub_op = (op_r == 2'b01);

    add_sub #(.DATAW(DATAW)) u_add_sub (
        .i_dataa  (a_r),
        .i_datab  (b_r),
        .i_op     (addsub_op),
        .o_result (addsub_res)
    );

    assign mul_res = a_r * b_r;
    assign sq_res  = a_r * a_r;

    reg [DATAW-1:0] comb_res;
    always @(*) begin
        case (op_r)
            2'b00: comb_res = addsub_res;
            2'b01: comb_res = addsub_res;
            2'b10: comb_res = mul_res;
            2'b11: comb_res = sq_res;
            default: comb_res = {DATAW{1'b0}};
        endcase
    end

    always @(posedge clk) begin
        if (!rstn) begin
            a_r  <= {DATAW{1'b0}};
            b_r  <= {DATAW{1'b0}};
            op_r <= 2'b00;
            o_r  <= {DATAW{1'b0}};
        end else begin
            a_r  <= i_dataa;
            b_r  <= i_datab;
            op_r <= i_op;
            o_r  <= comb_res;
        end
    end

    assign o_result = o_r;
/******* Your code ends here ********/

endmodule
