----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.11.2025 09:17:18
-- Design Name: 
-- Module Name: afficher2025 - Behavioral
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

entity afficher2025 is
  Port (an : out std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0));
end afficher2025;

architecture Behavioral of afficher2025 is
    signal DI_sig  : std_logic_vector(3 downto 0);
    signal Aff_sig : std_logic_vector(1 downto 0);
begin
        DI_sig <= "0101";
        Aff_sig <= "11"; 
        
        with Aff_sig select
        an <= "1110" when "00",
              "1101" when "01",
              "1011" when "10",
              "0111" when "11",
              (others => '1') when others;
              
     with DI_sig select
        seg <= "0000001" when "0000",
               "1001111" when "0001",
               "0100100" when "0010",
               "0000110" when "0011",
               "1001100" when "0100",
               "0010010" when "0101",
               "0100000" when "0110",
               "0001111" when "0111",
               "0000000" when "1000",
               "0000100" when "1001",
               (others => '1') when others; 
        
end Behavioral;
