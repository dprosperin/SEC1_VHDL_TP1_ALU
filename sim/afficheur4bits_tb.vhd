----------------------------------------------------------------------------------
-- Testbench for afficheur4bits
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity afficheur4bits_tb is
end afficheur4bits_tb;

architecture Behavioral of afficheur4bits_tb is

    -- Signals for DUT
    signal clk_tb : std_logic := '0';
    signal an_tb  : std_logic_vector(3 downto 0);
    signal seg_tb : std_logic_vector(6 downto 0);

    -- Clock period for 100 MHz = 10 ns
    constant CLK_PERIOD : time := 10 ns;

begin

    ----------------------------------------------------------------------------
    -- Clock generator : 100 MHz
    ----------------------------------------------------------------------------
    clk_process : process
    begin
        clk_tb <= '0';
        wait for CLK_PERIOD / 2;
        clk_tb <= '1';
        wait for CLK_PERIOD / 2;
    end process;


    ----------------------------------------------------------------------------
    -- DUT instantiation
    ----------------------------------------------------------------------------
    DUT : entity work.afficheur4bits
        port map (
            clk => clk_tb,
            an  => an_tb,
            seg => seg_tb
        );


    ----------------------------------------------------------------------------
    -- Simulation control
    ----------------------------------------------------------------------------
    stim_proc : process
    begin
        -- Let the design run long enough to see compteur cycling
        wait for 50 ms;

        -- End of simulation
        assert false report "Simulation end" severity failure;
    end process;

end Behavioral;
