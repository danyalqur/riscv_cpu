library ieee;   
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity romtestbench is   
end entity romtestbench;   

architecture test of romtestbench is 
	signal in1, in2: std_logic_vector(4 downto 0);      
	signal out1, out2: std_logic_vector(31 downto 0);          
begin       

	G1: entity work.rom(dataflow) 
	port map (addr1=>in1, addr2=>in2, data_out1=>out1, data_out2=>out2); 
	
	in1 <= "00000", "00001" after 20 NS, "00010" after 40 NS, "00011" after 60 NS, "00100" after 80 NS, 
	"00101" after 100 NS, "00110" after 120 NS, "00111" after 140 NS, "01000" after 160 NS, "01001" after 180 NS, 
	"01010" after 200 NS, "01011" after 220 NS, "01100" after 240 NS, "01101" after 260 NS, "01110" after 280 NS, 
	"01111" after 300 NS, "10000" after 320 NS, "10001" after 340 NS, "10010" after 360 NS, "10011" after 380 NS, 
	"10100" after 400 NS, "10101" after 420 NS, "10110" after 440 NS, "10111" after 460 NS, "11000" after 480 NS, 
	"11001" after 500 NS , "11010" after 520 NS, "11011" after 540 NS, "11100" after 560 NS, "11101" after 580 NS, 
	"11110" after 600 NS, "11111" after 620 NS, "00000" after 640 NS; 
	
	in2 <= "00001", "00010" after 30 NS, "00011" after 50 NS, "00100" after 70 NS, "00101" after 90 NS, 
	"00110" after 110 NS, "00111" after 130 NS, "01000" after 150 NS, "01001" after 170 NS, "01010" after 190 NS, 
	"01011" after 210 NS, "01100" after 230 NS, "01101" after 250 NS, "01110" after 270 NS, "01111" after 290 NS, 
	"10000" after 310 NS, "10001" after 330 NS, "10010" after 350 NS, "10011" after 370 NS, "10100" after 390 NS, 
	"10101" after 410 NS, "10110" after 430 NS, "10111" after 450 NS, "11000" after 470 NS, "11001" after 490 NS, 
	"11010" after 510 NS , "11011" after 530 NS, "11100" after 550 NS, "11101" after 570 NS, "11110" after 590 NS, 
	"11111" after 610 NS, "00000" after 630 NS, "00001" after 650 NS;


end architecture test;
