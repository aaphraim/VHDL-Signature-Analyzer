
-- Prelab 10 Task 1 Testbench 

library ieee;
use ieee.std_logic_1164.all; 
use work.all;

entity mux_tb is 
end mux_tb;

architecture test of mux_tb is
	signal s1, s0 : std_logic;
	signal in0, in1, in2, in3 : std_logic_vector(3 downto 0);
	signal outv : std_logic_vector(3 downto 0);	
	constant period : time := 100 ns;
begin 
	
	-- Entity instantiation with port map
	uut: entity mux_4x_4to1
		port map(
			s1 => s1,
			s0 => s0,
			in_vector_0 => in0,
			in_vector_1 => in1,
			in_vector_2 => in2,
			in_vector_3 => in3,
			out_vector => outv
		);		
		
	process
	begin  
		in0 <= "0001";
		in1 <= "0010";
		in2 <= "0100";
		in3 <= "1000";
		
		-- Case 00
		s1 <= '0'; s0 <= '0'; wait for period;
		assert outv = in0 report "FAIL: select 00" severity error;  
		
		-- Case 01
		s1 <= '0'; s0 <= '1'; wait for period;
		assert outv = in1 report "FAIL: select 01" severity error;
		
		-- Case 10
		s1 <= '1'; s0 <= '0'; wait for period;
		assert outv = in2 report "FAIL: select 10" severity error;
		
		-- Case 11
		s1 <= '1'; s0 <= '1'; wait for period;
		assert outv = in3 report "FAIL: select 11" severity error;
		
		wait;
	end process;
end test;
		
	
