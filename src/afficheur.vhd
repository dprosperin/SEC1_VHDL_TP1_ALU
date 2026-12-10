----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.11.2025 20:48:35
-- Design Name: 
-- Module Name: afficheur - Behavioral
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

entity afficheur is
  Port (DI : in std_logic_vector(3 downto 0);
        Aff: in std_logic_vector(1 downto  0);
        an : out std_logic_vector(3 downto 0);
        seg : out std_logic_vector(6 downto 0)
        );
end afficheur;

architecture Behavioral of afficheur is
        
begin
     with Aff select
        an <= "1110" when "00",
              "1101" when "01",
              "1011" when "10",
              "0111" when "11",
              (others => '1') when others;
              
     with DI select
        seg <= "0000001" when "0000",
               "1001111" when "0001",
               "0010010" when "0010",
               "0000110" when "0011",
               "1001100" when "0100",
               "0100100" when "0101",
               "0100000" when "0110",
               "0001111" when "0111",
               "0000000" when "1000",
               "0000100" when "1001",
               (others => '1') when others;
end Behavioral;
