----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.11.2025 18:38:11
-- Design Name: 
-- Module Name: alu - Behavioral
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

entity ALU is 
    Port ( x : in std_logic_vector(3 downto 0);
           y : in std_logic_vector(3 downto 0);
           op: in std_logic_vector(1 downto 0);
           z : out std_logic_vector(3 downto 0);
--           overflow : out std_logic;
           signe : out std_logic
            );
end ALU;

architecture Behavioral of alu is
    signal xop : unsigned(4 downto 0);
    signal yop : unsigned(4 downto 0);
    signal result : unsigned(4 downto 0);
begin
    xop <= unsigned('0' & x(3 downto 0));
    yop <= unsigned('0' & y(3 downto 0));
    result <= xop - yop; 
    signe <= std_logic(result(4)) when op = "01" else '0';
    with op select 
        z <= std_logic_vector(unsigned(x) + unsigned(y)) when "00",
             std_logic_vector(result(3 downto 0)) when "01",
             x and y when "10",
             x or y when "11",
             (others => '0') when others;

end Behavioral;
