----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.11.2025 11:33:39
-- Design Name: 
-- Module Name: source_file - Behavioral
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
use IEEE.NUMERIC_STD.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity source_file is
    Port ( BP0 : in STD_LOGIC;
           seg : out std_logic_vector(6 downto 0);
           an  : out std_logic_vector(3 downto 0));
end source_file;

architecture Behavioral of source_file is

begin
    an <= "1110";
    seg <= "1000000" when BP0 = '0' else
           "1111001";

end Behavioral;