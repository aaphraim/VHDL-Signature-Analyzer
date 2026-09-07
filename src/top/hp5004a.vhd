
-- hp5004a

library ieee;
use ieee.std_logic_1164.all;
use work.all;

entity hp5004a is
    port(
        rst_bar : in  std_logic;
        clk     : in  std_logic;

        start   : in  std_logic;
        starte  : in  std_logic;

        stop    : in  std_logic;
        stope   : in  std_logic;

        clock   : in  std_logic;
        clocke  : in  std_logic;

        data    : in  std_logic;

        segs    : out std_logic_vector(6 downto 0);
        digs    : out std_logic_vector(3 downto 0)
    );
end hp5004a;

architecture structural of hp5004a is

    signal start_edge_sig : std_logic;
    signal stop_edge_sig  : std_logic;
    signal clock_edge_sig : std_logic;

    signal gate_sig       : std_logic;
    signal buff_ld_en_sig : std_logic;

    signal lfsr_sig       : std_logic_vector(15 downto 0);
    signal buffer_sig     : std_logic_vector(15 downto 0);

    signal prescalar_sig  : std_logic;

begin

    -- Start edge selector
    u0 : entity work.select_edge
        port map(
            clk      => clk,
            rst_bar  => rst_bar,
            sig_in   => start,
            edge_sel => starte,
            edge_out => start_edge_sig
        );

    -- Stop edge selector
    u1 : entity work.select_edge
        port map(
            clk      => clk,
            rst_bar  => rst_bar,
            sig_in   => stop,
            edge_sel => stope,
            edge_out => stop_edge_sig
        );

    -- DUT clock edge selector
    u2 : entity work.select_edge
        port map(
            clk      => clk,
            rst_bar  => rst_bar,
            sig_in   => clock,
            edge_sel => clocke,
            edge_out => clock_edge_sig
        );

    -- Gate-generation FSM
    u3 : entity work.gate_gen
        port map(
            clk        => clk,
            rst_bar    => rst_bar,
            start_edge => start_edge_sig,
            stop_edge  => stop_edge_sig,
            gate       => gate_sig,
            buff_ld_en => buff_ld_en_sig
        );

    -- Signature LFSR
    u4 : entity work.hp5004a_lfsr
        port map(
            clk      => clk,
            rst_bar  => rst_bar,
            gate     => gate_sig,
            enable   => clock_edge_sig,
            clear    => buff_ld_en_sig,
            data_in  => data,
            lfsr_out => lfsr_sig
        );

    -- Hold completed signature for display
    u5 : entity work.buffer_reg
        port map(
            rst_bar  => rst_bar,
            clk      => clk,
            enable   => buff_ld_en_sig,
            data_in  => lfsr_sig,
            data_out => buffer_sig
        );

    -- Display prescalar
    u6 : entity work.prescalar
        port map(
            clk     => clk,
            rst_bar => rst_bar,
            pout    => prescalar_sig
        );

    -- 4-digit multiplexed display
    u7 : entity work.multiplexed_display_driver
        port map(
            clk       => clk,
            rst_bar   => rst_bar,
            prescalar => prescalar_sig,
            signature => buffer_sig,
            segs      => segs,
            digs      => digs
        );

end structural;