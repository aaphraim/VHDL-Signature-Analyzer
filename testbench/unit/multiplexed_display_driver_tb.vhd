library ieee;
use ieee.std_logic_1164.all;
use work.all;

entity multiplexed_display_driver_tb is
end multiplexed_display_driver_tb;

architecture tb_architecture of multiplexed_display_driver_tb is

	-- Stimulus signals
	signal rst_bar : std_logic;
	signal signature : std_logic_vector(15 downto 0) := "0101100110101110";
	-- Observed signals
	signal segs : std_logic_vector(6 downto 0);
	signal digs : std_logic_vector(3 downto 0);
	signal clk :  std_logic := '0';
	
	constant period : time := 100 ns;
	
begin

	-- Unit Under Test port map
	UUT : entity multiplexed_display_driver
		port map (
			clk => clk,
			rst_bar => rst_bar,
			signature => signature,
			segs => segs,
			digs => digs
		);

	stim: process (clk)
	begin
		clk <= not clk after period/2;
	end process;
	
	rst_bar <= '0', '1' after 2 * period;
		
end tb_architecture;




