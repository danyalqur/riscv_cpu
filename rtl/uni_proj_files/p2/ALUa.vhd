library ieee; 
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all; 

entity alua is     
	port ( a, b: in std_logic_vector(31 downto 0); -- inputs, a and b to be operated on 
	clk:in std_logic;							   -- input, clock signal to allow for RTL coding
	opcode: in std_logic_vector(5 downto 0);       -- input, opcode to determine what operation to carry out on a and b      
	c: out std_logic_vector(31 downto 0) ); 	   -- output, result of operation on a and b   
end entity alua; 
architecture dataflow of alua is  
begin
	process(clk)		  -- process sensitive to clock signal only
	begin
	if(rising_edge(clk)) then	-- statements only triggered at rising edge of clock
	if (opcode = "001101") then	-- addition operation
		c <= a + b;    
	elsif(opcode = "001000") then -- subtraction operation
		c <= a - b;  
	elsif(opcode = "000111") then -- magnitude of a operation
		c <= abs(a);    	
	elsif(opcode = "001010") then -- -a operation
		c <= -a ;
	elsif(opcode = "000101") then -- magnitude of b operation
		c <= abs(b);
	elsif(opcode = "001011") then -- -b operation 
		c <= -b; 
	elsif(opcode = "001100") then -- bitwise OR operation
		c <= a or b; 
	elsif(opcode = "001110") then -- bitwise NOT a operation
		c <= not a; 
	elsif(opcode = "000011") then -- bitwise NOT b operation 
		c <= not b; 
	elsif(opcode = "001111") then -- bitwise a AND b operation 
		c <= a and b; 
	elsif(opcode = "000100") then -- bitwise a XOR b operation
		c <= a xor b; 
	else 
		c <= X"00000000";		  -- input validation, ensuring invalid opcode gets result of '0'
	end if;
	end if;
	end process;
end architecture dataflow; 