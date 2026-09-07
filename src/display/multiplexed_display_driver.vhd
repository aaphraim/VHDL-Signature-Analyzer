
-- Multiplexed Display Driver

library ieee;
use ieee.std_logic_1164.all;
use work.all;

entity multiplexed_display_driver is
    port(
        clk       : in  std_logic;
        rst_bar   : in  std_logic;
        prescalar : in  std_logic;
        signature : in  std_logic_vector(15 downto 0);
        segs      : out std_logic_vector(6 downto 0);
        digs      : out std_logic_vector(3 downto 0)
    );
end multiplexed_display_driver;

architecture structural of multiplexed_display_driver is

    signal sel     : std_logic_vector(1 downto 0);
    signal mux_out : std_logic_vector(3 downto 0);

begin

    u0 : entity work.mux_4x_4to1
        port map(
            s1          => sel(1),
            s0          => sel(0),
            in_vector_0 => signature(3 downto 0),
            in_vector_1 => signature(7 downto 4),
            in_vector_2 => signature(11 downto 8),
            in_vector_3 => signature(15 downto 12),
            out_vector  => mux_out
        );

    u1 : entity work.funny_hex_seven
        port map(
            abcd    => mux_out,
            segment => segs
        );

    u2 : entity work.decoder_1of4
        port map(
            s1           => sel(1),
            s0           => sel(0),
            digit_driver => digs
        );

    u3 : entity work.digit_counter
        port map(
            clk     => clk,
            rst_bar => rst_bar,
            enable  => prescalar,
            sel     => sel
        );

end structural;