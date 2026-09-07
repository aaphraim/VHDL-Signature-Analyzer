
-- Prelab 10 Task 2 Testbench

library ieee;
use ieee.std_logic_1164.all; 
use work.all;

entity funnyhex_seven_tb is
end funnyhex_seven_tb;

architecture test of funnyhex_seven_tb is
	signal fhex : std_logic_vector(3 downto 0);
	signal segments : std_logic_vector(6 downto 0);
	constant period : time := 100 ns;
begin 
	
	-- Entity instantiations
	uut : entity funnyhex_seven
		port map(
			fhex => fhex,
			segments => segments
		);	
		
	process
	begin  
		-- Checking all the input combinations
		fhex <= "0000"; wait for period;
		
		fhex <= "0001"; wait for period;
		
		fhex <= "0010"; wait for period;
		
		fhex <= "0011"; wait for period;
		
		fhex <= "0100"; wait for period;
		
		fhex <= "0101"; wait for period;
		
		fhex <= "0110"; wait for period; 
		
		fhex <= "0111"; wait for period; 
		
		fhex <= "1000"; wait for period; 
		
		fhex <= "1001"; wait for period; 
		
		fhex <= "1010"; wait for period; 
		
		fhex <= "1011"; wait for period; 
		
		fhex <= "1100"; wait for period; 
		
		fhex <= "1101"; wait for period; 
		
		fhex <= "1110"; wait for period; 
		
		fhex <= "1111"; wait for period; 
		
		wait;
	end process;
end test;	 

