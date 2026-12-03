library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity decodera is
port (instr: in std_logic_vector(31 downto 0); -- input, instruction that is broken down into opcode, address 1, 2 and 3
	opcode: out std_logic_vector(5 downto 0); -- output, opcode for ALU
	addr1, addr2, addr3: out std_logic_vector(4 downto 0); -- output, address 1, 2 and 3 for ROM
	pad: out std_logic_vector(10 downto 0));   -- useless 0s
end entity decodera;

architecture dataflow of decodera is
begin
	opcode<= instr(31 downto 26); -- simple operation to take specific values from instruction vector repeated
	addr1<= instr(25 downto 21);
	addr2<= instr(20 downto 16);
	addr3<= instr(15 downto 11);
	pad<= instr(10 downto 0);

end architecture dataflow;