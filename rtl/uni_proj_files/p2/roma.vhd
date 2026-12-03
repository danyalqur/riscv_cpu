library ieee; 
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity roma is 
	port( clk:in std_logic;	-- input clock signal
	addr1, addr2, addr3: in std_logic_vector(4 downto 0); --inputs, address 1 and 2 give the values to be operated on by ALU. Address 3 is where the ALU result is written back	into the ROM
	data_out1, data_out2: out std_logic_vector(31 downto 0); --outputs, data_out 1 and 2 are the corresponding stored values at address 1 and 2 respectively
	din: in std_logic_vector(31 downto 0)); -- input, din is the ALU result written back into the ROM at address 3
end entity roma;

architecture dataflow of roma is
type romdata is array(0 to 31) of std_logic_vector(31 downto 0); -- improvement on part 1 design, here i am using an array to represent the ROM
signal romvals: romdata:=

	(X"00000000", X"00000000", X"00017E89", X"0000428E", X"00014DF4", X"000160E9", X"00010079", X"0001501C", X"0000FC45", 
	  X"0000CA25", X"00015AFB", X"00002C4C", X"00006795", X"00008060", X"00007EAB", X"0001538A", X"000116E0", X"000034A7", 
	  X"00016181", X"00008F0F", X"0001617F", X"000040E6", X"0000B4D5", X"0000476F", X"00016639", X"00012AE3", X"00010396",
	  X"0000E694", X"00003456", X"00017467", X"00009350", X"00000000");
begin
	
	process(clk)  -- process sensitive to clock signal only
	begin 
		if (rising_edge(clk)) then	-- statements only triggered at rising edge of clock				  
			data_out1 <= romvals(CONV_INTEGER(addr1)); -- data_out1 is corresponding value stored at address 1, conversion is used to convert std_logic vector to integer for array location
			data_out2 <= romvals(CONV_INTEGER(addr2)); -- data_out2 is corresponding value stored at address 2
			romvals(CONV_INTEGER(addr3)) <= din;	   -- din, result from alu, is stored in location provided by address 3
		end if;
	end process;
		 
	end architecture dataflow;