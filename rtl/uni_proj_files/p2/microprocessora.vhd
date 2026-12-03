library ieee;   
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity microprocessora is
	port(
	clk: in std_logic;						 -- input, clock signal
	instru: in std_logic_vector(31 downto 0);-- input, instruction
	tbop : out std_logic_vector(5 downto 0); -- output, opcode variable set up to measure opcode value over time in testbench
	tbad1 : out std_logic_vector(4 downto 0);-- output, address 1 variable set up to measure address 1 value over time in testbench
	tbad2 : out std_logic_vector(4 downto 0);-- output, address 2 variable set up to measure address 2 value over time in testbench
	tbad3 : out std_logic_vector(4 downto 0);-- output, address 3 variable set up to measure address 3 value over time in testbench

	tbout1, tbout2: out std_logic_vector(31 downto 0); -- output, data_out1 and 2/ a and b variable set up to measure a and b (ROM outputs/ ALU inputs) over time in testbench 
	tbc: out std_logic_vector(31 downto 0);  -- output, result variable set up to measure ALU output over time in testbench
	tbdin: out std_logic_vector(31 downto 0) -- output, write back variable set up to measure ALU output, that is written back to ROM, over time in testbench
);

end entity microprocessora; 

architecture dataflow of microprocessora is
signal in5 : std_logic_vector(5 downto 0);	 -- in5 is opcode, ROM input signal
signal in1 : std_logic_vector(4 downto 0);	 -- in1 is address 1, ROM input signal
signal in2 : std_logic_vector(4 downto 0);	 -- in2 is address 2, ROM input	signal
signal in6 : std_logic_vector(4 downto 0);   -- in6 is address 3, ROM input	signal

signal  in3, in4: std_logic_vector(31 downto 0); -- in3 and in4 are ROM outputs (data_out1 and 2) and ALU inputs (a and b) signals
signal	out1: std_logic_vector(31 downto 0);  --out1 is ALU output signal
signal  din: std_logic_vector(31 downto 0);	 -- din is write back variable which is ALU output signal

begin
   
	G1: entity work.decodera(dataflow) -- instruction sent to decoder to get opcode, address 1, 2 and 3
		port map(instr=>instru, opcode =>in5, addr1=>in1, addr2=>in2, addr3=>in6); 
		tbop<= in5;
		tbad1<= in1;
		tbad2<= in2;
		tbad3<= in6;


	
	G2: entity work.roma(dataflow) -- address 1, 2, 3 and din are sent to retrieve a and b for ALU and store write back variable
		port map (clk=>clk, addr1=>in1, addr2=>in2, addr3=> in6, data_out1=>in3, data_out2=>in4, din=>din);
		tbout1<= in3;
		tbout2<= in4;
		tbdin<= din;

	
	G3: entity work.alua(dataflow) -- a, b and write back variable are sent and result is retrieved
		port map (clk=>clk, a=>in3, b=>in4, opcode=>in5, c=>out1);
		tbc <= out1;  
	
		din <= out1; -- write back variable is gets value from output of ALU
	
end architecture dataflow; 