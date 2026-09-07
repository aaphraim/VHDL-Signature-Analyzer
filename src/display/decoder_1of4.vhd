				
-- Prelab 10 Task 3

library ieee;
use ieee.std_logic_1164.all;

entity decoder_1of4 is
	port(
		s1, s0 : in std_logic;
		digit_driver : out std_logic_vector(3 downto 0)
	);
end decoder_1of4;  

architecture behavioral of decoder_1of4 is 
	signal s : std_logic_vector(1 downto 0);
begin 		
	
	s <= s1 & s0;
	
	process(s)
	begin 
		-- Case statement
		case s is 
			when "00" => digit_driver <= "0001";
			when "01" => digit_driver <= "0010";
			when "10" => digit_driver <= "0100";
			when "11" => digit_driver <= "1000";
			when others => digit_driver <= "0000";	
		end case;
	end process;
end behavioral;	


	