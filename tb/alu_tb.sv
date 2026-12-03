`timescale 1ns/1ps

module alu_tb();
    logic [31:0] a, b;
    logic [3:0] op;
    logic [31:0] result;

    // Instantiate the DUT (the ALU)
    alu dut(.a(a), .b(b), .op(op), .result(result));

    // Apply inputs one at a time and test each opcode
    initial begin
        // default test
        a = 32'd20; b = 32'd10; #10;
        assert (result == 32'd0) else $error("default test failed: result = %0d", result);

        // addition test 
        op = 4'b0000; #10;
        assert (result == 32'd30) else $error("addition test failed: %0d + %0d gave result = %0d",a, b, result); 

        // subtraction test 
        op = 4'b0001; #10;
        assert (result == 32'd10) else $error("subtraction test failed: %0d - %0d gave result = %0d",a, b, result); 

        // bitwise AND test 
        a = 32'b00001111; b = 32'b00001010; op = 4'b0010; #10;
        assert (result == 32'b00001010) else $error("bitwise AND test failed: %0d & %0d gave result = %0d",a, b, result); 

        // bitwise OR test 
        op = 4'b0011; #10;
        assert (result == 32'b00001111) else $error("bitwise OR test failed: %0d | %0d gave result = %0d",a, b, result); 

        // bitwise XOR test 
        op = 4'b0100; #10;
        assert (result == 32'b00000101) else $error("bitwise XOR test failed: %0d ^ %0d gave result = %0d",a, b, result); 

        // signed less than test 
        a = 32'h0000_0001; b = 32'h8000_0001; op = 4'b0101; #10;
        assert (result == 32'b0) else $error("signed less than test failed: %0d < %0d gave result = %0d",a, b, result); 

        // unsigned less than test
        op = 4'b0110; #10;
        assert (result == 32'b1) else $error("unsigned less than test failed: %0d < %0d gave result = %0d",a, b, result); 

        // logical left shift test
        a = 32'b0000_1001; b = 32'd2; op = 4'b0111; #10;
        assert (result == 32'b0010_0100) else $error("logicalleft shift test failed: %0d << %0d gave result = %0d",a, b, result);

        // logical right shift test
        a = 32'b0000_1001; b = 32'd2; op = 4'b1000; #10;
        assert (result == 32'b0000_0010) else $error("logical right shift test failed: %0d >> %0d gave result = %0d",a, b, result);

        // arithmetic right shift test
        a = 32'h8000_1001; b = 32'd2; op = 4'b1001; #10;
        assert (result ==  32'b1110_0000_0000_0000_0000_0100_0000_0000) else $error("arithmetic right shift test failed: %0d >> %0d gave result = %0d",a, b, result);
    
        // Stop the simulation
        $display("All tests passed!");
        $finish;

    end

    // make verilator dump waves to a VCD file
    initial begin
        $dumpfile("sim/alu_tb_dump.vcd");
        $dumpvars(0, alu_tb);
    end
    
endmodule

// verilator command: verilator --binary -j 0 --trace -Irtl tb/alu_tb.sv rtl/alu.sv --top-module alu_tb -o sim_run 
// run command: ./obj_dir/sim_run