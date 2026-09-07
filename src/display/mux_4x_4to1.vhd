		   
-- Prelab 10 Task 1

library ieee;
use ieee.std_logic_1164.all;

entity mux_4x_4to1 is
	port (
		s1, s0 : in std_logic;
		in_vector_0, in_vector_1, in_vector_2, in_vector_3 : in std_logic_vector(3 downto 0);
		out_vector : out std_logic_vector(3 downto 0)
	);
end mux_4x_4to1;

architecture behavioral of mux_4x_4to1 is 
	-- Create signal for sensitivity list
	signal s : std_logic_vector(1 downto 0);
begin 										
	s <= s1 & s0;
	
	process(s, in_vector_0, in_vector_1, in_vector_2, in_vector_3)
	begin 
		-- Case statement
		case (s) is
			when "00" => out_vector <= in_vector_0;
			when "01" => out_vector <= in_vector_1;
			when "10" => out_vector <= in_vector_2;
			when "11" => out_vector <= in_vector_3;
			when others => out_vector <= (others => '0');
		end case;
	end process;
end behavioral;

	