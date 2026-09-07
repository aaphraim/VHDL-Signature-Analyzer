
-- Gate Gen

library ieee;
use ieee.std_logic_1164.all;

entity gate_gen is
    port(
        clk        : in  std_logic;
        rst_bar    : in  std_logic;
        start_edge : in  std_logic;
        stop_edge  : in  std_logic;
        gate       : out std_logic;
        buff_ld_en : out std_logic
    );
end gate_gen;

architecture three_process_fsm of gate_gen is

    type state_type is (
        idle,
        gate_active,
        load_buffer,
        done
    );

    signal present_state : state_type;
    signal next_state    : state_type;

begin

    -- State register
    state_reg : process(clk)
    begin
        if rising_edge(clk) then

            if rst_bar = '0' then
                present_state <= idle;
            else
                present_state <= next_state;
            end if;

        end if;
    end process;


    -- Output logic
    outputs : process(present_state)
    begin

        gate       <= '0';
        buff_ld_en <= '0';

        case present_state is

            when idle =>
                null;

            when gate_active =>
                gate <= '1';

            when load_buffer =>
                buff_ld_en <= '1';

            when done =>
                null;

        end case;

    end process;


    -- Next-state logic
    next_state_logic : process(present_state, start_edge, stop_edge)
    begin

        case present_state is

            when idle =>
                if start_edge = '1' then
                    next_state <= gate_active;
                else
                    next_state <= idle;
                end if;

            when gate_active =>
                if stop_edge = '1' then
                    next_state <= load_buffer;
                else
                    next_state <= gate_active;
                end if;

            when load_buffer =>
                next_state <= done;

            when done =>
                next_state <= idle;

        end case;

    end process;

end three_process_fsm;