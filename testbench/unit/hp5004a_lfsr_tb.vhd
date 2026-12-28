	   
-------------------------------------------------------------------------------
-- File: hp5004a_lfsr_tb.vhd
-- Description:
--   Self-checking unit testbench for the 16-bit HP 5004A-style LFSR.
--
--   Test pattern: 1000000000000000
--   Expected signature: 814A

library ieee;
use ieee.std_logic_1164.all;

entity hp5004a_lfsr_tb is
end hp5004a_lfsr_tb;

architecture testbench of hp5004a_lfsr_tb is

    signal clk      : std_logic := '0';
    signal rst_bar  : std_logic := '0';
    signal gate     : std_logic := '0';
    signal enable   : std_logic := '0';
    signal clear    : std_logic := '0';
    signal data_in  : std_logic := '0';
    signal lfsr_out : std_logic_vector(15 downto 0);

    constant CLK_PERIOD : time := 250 ns;

begin

    -- Device Under Test
    dut : entity work.hp5004a_lfsr
        port map(
            clk      => clk,
            rst_bar  => rst_bar,
            gate     => gate,
            enable   => enable,
            clear    => clear,
            data_in  => data_in,
            lfsr_out => lfsr_out
        );


    -- System clock
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;

            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;


    -- Test stimulus
    stimulus : process
    begin

        -- Reset
        rst_bar <= '0';
        wait for CLK_PERIOD * 2;

        rst_bar <= '1';
        gate    <= '1';
        enable  <= '1';


        -- First bit = 1
        data_in <= '1';
        wait for CLK_PERIOD;


        -- Remaining 15 bits = 0
        data_in <= '0';

        for i in 0 to 14 loop
            wait for CLK_PERIOD;
        end loop;


       -- Verify expected signature
        wait for 1 ns;

        if lfsr_out = x"814A" then
            report "PASS: LFSR produced expected signature 814A" severity note;
        else
            report "FAIL: Expected signature 814A" severity error;
        end if;


        -- Verify clear operation
        clear <= '1';
        wait for CLK_PERIOD;

        clear <= '0';
        wait for 1 ns;

        if lfsr_out = x"0000" then
            report "PASS: LFSR cleared successfully" severity note;
        else
            report "FAIL: LFSR did not clear correctly" severity error;
        end if;

        wait;

    end process;

end testbench;
