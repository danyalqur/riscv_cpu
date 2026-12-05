module register_file(input logic clk, we,
                input logic [4:0] ra1, ra2, wa,
                output logic [31:0] rd1, rd2,
                input logic [31:0] wd);

logic [31:0] register [31:0];

assign rd1 = (ra1 == 0) ? 32'b0 : register[ra1]; // use ternary operator to ensure 0 is read at address 0, otherwise read the value at the address
assign rd2 = (ra2 == 0) ? 32'b0 : register[ra2];

always_ff @(posedge clk)
begin
if(we && (wa != 0)) // write to the register file only if enabled and not attempting to write to register 0
    register[wa] <= wd;
end

endmodule