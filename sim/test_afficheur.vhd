----------------------------------------------------------------------------------
-- Testbench pour l'afficheur 7 segments
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity afficheur_tb is
end afficheur_tb;

architecture Behavioral of afficheur_tb is

    -- Composant à tester
    component afficheur
        Port (
            DI  : in std_logic_vector(3 downto 0);
            Aff : in std_logic_vector(1 downto 0);
            an  : out std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0)
        );
    end component;

    -- Signaux TB
    signal DI_tb  : std_logic_vector(3 downto 0);
    signal Aff_tb : std_logic_vector(1 downto 0);
    signal an_tb  : std_logic_vector(3 downto 0);
    signal seg_tb : std_logic_vector(6 downto 0);

begin

    -- Instanciation du DUT
    DUT: afficheur
        port map (
            DI  => DI_tb,
            Aff => Aff_tb,
            an  => an_tb,
            seg => seg_tb
        );

    -- Processus de tests
    stim_proc: process
    begin
        ------------------------------------------------------------------
        -- Test des 4 positions d'anodes pour chaque chiffre 0 à 9
        ------------------------------------------------------------------
        for digit in 0 to 9 loop
            -- Convertir le chiffre en 4 bits
            DI_tb <= std_logic_vector(to_unsigned(digit, 4));

            -- Tester les 4 anodes
            Aff_tb <= "00";
            wait for 20 ns;

            Aff_tb <= "01";
            wait for 20 ns;

            Aff_tb <= "10";
            wait for 20 ns;

            Aff_tb <= "11";
            wait for 20 ns;
        end loop;

        ------------------------------------------------------------------
        -- Fin de simulation
        ------------------------------------------------------------------
        wait;
    end process;

end Behavioral;
