
-- hp5004alsfr

library ieee;
use ieee.std_logic_1164.all;

entity hp5004a_lfsr is
    port(
        clk      : in  std_logic;
        rst_bar  : in  std_logic;
        gate     : in  std_logic;
        enable   : in  std_logic;
        clear    : in  std_logic;
        data_in  : in  std_logic;
        lfsr_out : out std_logic_vector(15 downto 0)
    );
end hp5004a_lfsr;

architecture behavioral of hp5004a_lfsr is

    signal reg : std_logic_vector(15 downto 0) := (others => '0');

begin

    process(clk)

        variable feedback : std_logic;

    begin
        if rising_edge(clk) then

            if rst_bar = '0' then
                reg <= (others => '0');

            elsif clear = '1' then
                reg <= (others => '0');

            elsif gate = '1' and enable = '1' then

                feedback := data_in
                            xor reg(15)
                            xor reg(11)
                            xor reg(8)
                            xor reg(6);

                reg(15 downto 1) <= reg(14 downto 0);
                reg(0) <= feedback;

            end if;

        end if;
    end process;

    lfsr_out <= reg;

end behavioral;