library ieee; 
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity rom is 
	port (addr1, addr2: in std_logic_vector(4 downto 0);
	data_out1, data_out2: out std_logic_vector(31 downto 0));
end entity rom;

architecture dataflow of rom is
begin
	data_out1 <= X"00000000" when addr1="00000"  -- 0 
	else X"00000000" when addr1="00001"   	    -- 1
	else X"00017E89" when addr1="00010"     -- 2   
	else X"0000428E" when addr1="00011"	 -- 3
	else X"00014DF4" when addr1="00100"	 -- 4 
	else X"000160E9" when addr1="00101"	 -- 5
	else X"00010079" when addr1="00110"	 -- 6
	else X"0001501C" when addr1="00111"	 -- 7
	else X"0000FC45" when addr1="001000"	 -- 8
	else X"0000CA25" when addr1="001001"	 -- 9
	else X"00015AFB" when addr1="01010"   -- 10
	else X"00002C4C" when addr1="01011"	 -- 11
	else X"00006795" when addr1="01100"	 -- 12
	else X"00008060" when addr1="01101"	 -- 13
	else X"00007EAB" when addr1="01110"	 -- 14
	else X"0001538A" when addr1="01111"   -- 15
	else X"000116E0" when addr1="10000"  -- 16
	else X"000034A7" when addr1="10001"  -- 17
	else X"00016181" when addr1="10010"  -- 18
	else X"00008F0F" when addr1="10011"  -- 19
	else X"0001617F" when addr1="10100"  -- 20
	else X"000040E6" when addr1="10101"  -- 21
	else X"0000B4D5" when addr1="10110"  -- 22
	else X"0000476F" when addr1="10111"  -- 23
	else X"00016639" when addr1="11000"  -- 24
	else X"00012AE3" when addr1="11001"  -- 25
	else X"00010396" when addr1="11010"  -- 26
	else X"0000E694" when addr1="11011"  -- 27
	else X"00003456" when addr1="11100"  -- 28
	else X"00017467" when addr1="11101"  -- 29
	else X"00009350" when addr1="11110"  -- 30
	else X"00000000" when addr1="11111";	 -- 31
	
	data_out2 <= X"00000000" when addr2="00000"  -- 0 
	else X"00000000" when addr2="00001"   	    -- 1
	else X"00017E89" when addr2="00010"     -- 2   
	else X"0000428E" when addr2="00011"	 -- 3
	else X"00014DF4" when addr2="00100"	 -- 4 
	else X"000160E9" when addr2="00101"	 -- 5
	else X"00010079" when addr2="00110"	 -- 6
	else X"0001501C" when addr2="00111"	 -- 7
	else X"0000FC45" when addr2="001000"	 -- 8
	else X"0000CA25" when addr2="001001"	 -- 9
	else X"00015AFB" when addr2="01010"   -- 10
	else X"00002C4C" when addr2="01011"	 -- 11
	else X"00006795" when addr2="01100"	 -- 12
	else X"00008060" when addr2="01101"	 -- 13
	else X"00007EAB" when addr2="01110"	 -- 14
	else X"0001538A" when addr2="01111"   -- 15
	else X"000116E0" when addr2="10000"  -- 16
	else X"000034A7" when addr2="10001"  -- 17
	else X"00016181" when addr2="10010"  -- 18
	else X"00008F0F" when addr2="10011"  -- 19
	else X"0001617F" when addr2="10100"  -- 20
	else X"000040E6" when addr2="10101"  -- 21
	else X"0000B4D5" when addr2="10110"  -- 22
	else X"0000476F" when addr2="10111"  -- 23
	else X"00016639" when addr2="11000"  -- 24
	else X"00012AE3" when addr2="11001"  -- 25
	else X"00010396" when addr2="11010"  -- 26
	else X"0000E694" when addr2="11011"  -- 27
	else X"00003456" when addr2="11100"  -- 28
	else X"00017467" when addr2="11101"  -- 29
	else X"00009350" when addr2="11110"  -- 30
	else X"00000000" when addr2="11111";	-- 31
	
	end architecture dataflow;