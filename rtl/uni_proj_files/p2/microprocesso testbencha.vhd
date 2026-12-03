library ieee;   
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity microprocessortba is
end entity microprocessortba; 

architecture dataflow of microprocessortba is

signal tbop : std_logic_vector(5 downto 0);	 -- opcode signal
signal tbad1 : std_logic_vector(4 downto 0); -- address 1 signal
signal tbad2 : std_logic_vector(4 downto 0); -- address 2 signal
signal tbad3 : std_logic_vector(4 downto 0); -- address 3 signal

signal tbout1, tbout2: std_logic_vector(31 downto 0):= X"00000000"; -- data_out1 and 2/ a and b signal
signal tbc: std_logic_vector(31 downto 0);  -- result signal
signal tbdin: std_logic_vector(31 downto 0):=X"00000000"; -- write back signal


signal clk: std_logic:= '1'; -- initialise the clock signal
signal	instru: std_logic_vector(31 downto 0); -- instruction signal

begin
	process					-- 10 ns clock made with process, infinite loop
		begin
			clk <='1'; 
			wait for 5 ns;
			clk <= '0'; 
			wait for 5 ns;
	end process;
	
	instru <= "00110100001000100000000000000000", "00110100001000100000000000000000" after 100 NS;	-- same instruction of r1 + r2 stored in r0
	
	G1: entity work.microprocessora(dataflow) -- clock and instruction signals sent to microprocessor, measured signals recieved
		port map(clk=> clk, instru=>instru, tbop=> tbop, tbad1=> tbad1, tbad2=> tbad2, tbad3=> tbad3, tbout1=> tbout1, tbout2=> tbout2, tbc=>tbc, tbdin => tbdin);	
	
	 
	
end architecture dataflow;
	