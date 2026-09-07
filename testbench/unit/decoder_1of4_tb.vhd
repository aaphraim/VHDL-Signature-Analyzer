
-- Prelab 10 Task 3	Testbench

library ieee;
use ieee.std_logic_1164.all;
use work.all;

entity decoder_1of4_tb is
end decoder_1of4_tb;

architecture test of decoder_1of4_tb is
	signal s1, s0 : std_logic;
	signal digit_driver : std_logic_vector(3 downto 0);

	constant period : time := 100 ns;

begin
	-- Entity instantiation
	uut: entity decoder_1of4
		port map(
			s1 => s1,
			s0 => s0,
			digit_driver => digit_driver
		);
	
	process 
	begin	
		-- Testing input combinations
		s1 <= '0'; s0 <= '0'; wait for period;
		s1 <= '0'; s0 <= '1'; wait for period;
		s1 <= '1'; s0 <= '0'; wait for period;
		s1 <= '1'; s0 <= '1'; wait for period;
		wait;
	end process;
end test;