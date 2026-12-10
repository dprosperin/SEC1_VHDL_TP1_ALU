----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 11:44:35
-- Design Name: 
-- Module Name: test_bench - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity test_bench is
--  Port ( );
end test_bench;

architecture Behavioral of test_bench is

    -- Composant à tester
    component ALU
        Port ( x : in std_logic_vector(3 downto 0);
               y : in std_logic_vector(3 downto 0);
               op: in std_logic_vector(1 downto 0);
               z : out std_logic_vector(3 downto 0);
               signe : out std_logic
             );
    end component;

    -- Signaux pour relier au DUT
    signal x_tb, y_tb : std_logic_vector(3 downto 0);
    signal op_tb : std_logic_vector(1 downto 0);
    signal z_tb : std_logic_vector(3 downto 0);
    signal signe_tb : std_logic;

begin

    -- Instanciation de l'ALU
    DUT: ALU
        Port map (
            x => x_tb,
            y => y_tb,
            op => op_tb,
            z => z_tb,
            signe => signe_tb
        );

    -- Process de test
    stim_proc: process
    begin
        -- Test addition : op = "00"
        x_tb <= "0011"; -- 3
        y_tb <= "0101"; -- 5
        op_tb <= "00";
        wait for 20 ns;

        -- Test soustraction : op = "01"
        x_tb <= "0101"; -- 5
        y_tb <= "0011"; -- 3
        op_tb <= "01";
        wait for 20 ns;

        x_tb <= "0011"; -- 3
        y_tb <= "0101"; -- 5 (résultat négatif)
        op_tb <= "01";
        wait for 20 ns;

        -- Test AND : op = "10"
        x_tb <= "1100";
        y_tb <= "1010";
        op_tb <= "10"; -- result : 1000
        wait for 20 ns;

        -- Test OR : op = "11"
        x_tb <= "1100";
        y_tb <= "1010";
        op_tb <= "11"; -- result : 1110
        wait for 20 ns;

        -- Fin de simulation
        wait;
    end process;

end Behavioral;