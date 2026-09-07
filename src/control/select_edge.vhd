
-- Select Edge

library ieee;
use ieee.std_logic_1164.all;

entity select_edge is
    port(
        clk      : in  std_logic;
        rst_bar  : in  std_logic;
        sig_in   : in  std_logic;
        edge_sel : in  std_logic;  -- 1 = rising edge, 0 = falling edge
        edge_out : out std_logic
    );
end select_edge;

architecture behavioral of select_edge is

    signal sig_delayed : std_logic := '0';

begin

    process(clk)
    begin
        if rising_edge(clk) then

            if rst_bar = '0' then
                sig_delayed <= '0';
            else
                sig_delayed <= sig_in;
            end if;

        end if;
    end process;

    edge_out <= ((not sig_delayed) and sig_in)
                when edge_sel = '1'
                else
                (sig_delayed and (not sig_in));

end behavioral;