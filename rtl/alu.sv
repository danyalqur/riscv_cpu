module alu(input logic [31:0] a, b,
        input logic [3:0] op,
        output logic [31:0] result);

always_comb 
    case(op)
        4'b0000: result = a + b; // Addition
        4'b0001: result = a - b; // Subtraction
        4'b0010: result = a & b; // Bitwise AND
        4'b0011: result = a | b; // Bitwise OR
        4'b0100: result = a ^ b; // Bitwise XOR
        4'b0101: result = ($signed(a) < $signed(b)) ? 32'b1 : 32'b0; // signed less than
        4'b0110: result = (a < b) ? 32'b1 : 32'b0; // unsigned less than
        4'b0111: result = a << b[4:0]; // left shift
        4'b1000: result = a >> b[4:0]; // right shift
        4'b1001: result = $signed(a) >>> b[4:0]; // arithmetic right shift
        default: result = 32'b0; // Default case
    endcase

endmodule