
-------------------------------------------------------------------------------
-- File: hp5004a_tb.vhd
-- Description:
--   Integration testbench for the complete HP 5004A-inspired signature
--   analyzer. The testbench generates START, STOP, CLOCK, and DATA signals
--   to exercise the complete system.
--
--   Test pattern: 1000000000000000
--   Expected signature: 814A
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity hp5004a_tb is
end hp5004a_tb;

architecture testbench of hp5004a_tb is

    -- System inputs
    signal clk     : std_logic := '0';
    signal rst_bar : std_logic := '0';

    -- Signature analyzer inputs
    signal start   : std_logic := '0';
    signal starte  : std_logic := '1';
    signal stop    : std_logic := '0';
    signal stope   : std_logic := '1';
    signal clock   : std_logic := '0';
    signal clocke  : std_logic := '1';
    signal data    : std_logic := '0';

    -- Display outputs
    signal segs    : std_logic_vector(6 downto 0);
    signal digs    : std_logic_vector(3 downto 0);

    constant CLK_PERIOD : time := 250 ns;

begin

    -- Device Under Test
    dut : entity work.hp5004a
        port map(
            rst_bar => rst_bar,
            clk     => clk,

            start   => start,
            starte  => starte,

            stop    => stop,
            stope   => stope,

            clock   => clock,
            clocke  => clocke,

            data    => data,

            segs    => segs,
            digs    => digs
        );


    -- 4 MHz system clock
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
        wait for 1 us;

        rst_bar <= '1';
        wait for 1 us;


        -- Measurement 1
        --
        -- Apply:
        --     1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
        --
        -- Expected final signature: 814A


        -- START pulse
        start <= '1';
        wait for 500 ns;

        start <= '0';
        wait for 500 ns;


        -- First data bit = 1
        data <= '1';

        clock <= '1';
        wait for 500 ns;

        clock <= '0';
        wait for 500 ns;


        -- Remaining 15 data bits = 0
        data <= '0';

        for i in 0 to 14 loop

            clock <= '1';
            wait for 500 ns;

            clock <= '0';
            wait for 500 ns;

        end loop;


        -- STOP pulse
        stop <= '1';
        wait for 500 ns;

        stop <= '0';

        -- Allow result to be buffered
        wait for 2 us;


        -- Measurement 2
        --
        -- Repeat the same stream to verify that the analyzer clears the LFSR
        -- and can perform another independent measurement.

        start <= '1';
        wait for 500 ns;

        start <= '0';
        wait for 500 ns;


        data <= '1';

        clock <= '1';
        wait for 500 ns;

        clock <= '0';
        wait for 500 ns;


        data <= '0';

        for i in 0 to 14 loop

            clock <= '1';
            wait for 500 ns;

            clock <= '0';
            wait for 500 ns;

        end loop;


        stop <= '1';
        wait for 500 ns;

        stop <= '0';


        -- Allow display multiplexing to continue before ending simulation
        wait for 10 ms;

        report "Integration simulation completed."
            severity note;

        wait;

    end process;

end testbench;