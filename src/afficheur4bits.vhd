----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.11.2025 22:18:29
-- Design Name: 
-- Module Name: afficheur4bits - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity afficheur4bits is
  Port (clk : in std_logic;
        an : out std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0));
end afficheur4bits;

architecture Behavioral of afficheur4bits is
    signal DI_sig: std_logic_vector(3 downto 0);
    signal compteur: unsigned(1 downto 0) := "00";
    
    signal aff0 : std_logic_vector(3 downto 0);
    signal aff1 : std_logic_vector(3 downto 0);
    signal aff2 : std_logic_vector(3 downto 0);
    signal aff3 : std_logic_vector(3 downto 0);

begin

process(clk)
    variable divFreq : unsigned(18 downto 0) := (others => '0');  -- 19 bits
begin
    if rising_edge(clk) then
        
        if divFreq = 400000 - 1 then    -- 0 → 399999 = 400000 cycles
            divFreq := (others => '0');
            compteur <= compteur + 1;   -- action toutes les 4 ms
        else
            divFreq := divFreq + 1;
        end if;
    end if;
end process;

    aff3 <= "0010"; aff2 <= "0000"; aff1 <= "0010"; aff0 <= "0101";
    
    with std_logic_vector(compteur) select
        DI_sig <= aff0 when "00",
                  aff1 when "01",
                  aff2 when "10",
                  aff3 when "11",
                  (others => '0') when others;
                  
    with DI_sig select
        seg <= "1000000" when "0000", -- 0
               "1111001" when "0001", -- 1
               "0100100" when "0010", -- 2
               "0110000" when "0011", -- 3
               "0011001" when "0100", -- 4
               "0010010" when "0101", -- 5
               "0000010" when "0110", -- 6
               "1111000" when "0111", -- 7
               "0000000" when "1000", -- 8
               "0010000" when "1001", -- 9
               "0100011" when "1010", -- o
               "0111111" when "1011", -- -
                                        
               (others => '1') when others;
      
    with std_logic_vector(compteur) select
        an <= "1110" when "00",
              "1101" when "01",
              "1011" when "10",
              "0111" when "11",
              (others => '1') when others;
end Behavioral;
