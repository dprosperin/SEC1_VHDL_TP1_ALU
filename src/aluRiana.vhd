----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 26.11.2025 17:18:33
-- Design Name: 
-- Module Name: aluRiana - Behavioral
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

entity aluRiana is
    Port ( x : in std_logic_vector(3 DOWNTO 0);
           y : in STD_LOGIC_VECTOR (3 DOWNTO 0);
           OpCode : in STD_LOGIC_VECTOR (1 DOWNTO 0);
           nbz : out STD_LOGIC_VECTOR (3 DOWNTO 0);
           signe : out std_logic;
           
           clk : in std_logic;
           an : out std_logic_vector(3 downto 0);
           seg : out std_logic_vector(6 downto 0));
end aluRiana;

architecture archiAlu of aluRiana is
    signal DI_sig: std_logic_vector(3 downto 0);
    signal compteur: unsigned(1 downto 0) := "00";
    
    signal aff0 : std_logic_vector(3 downto 0);
    signal aff1 : std_logic_vector(3 downto 0);
    signal aff2 : std_logic_vector(3 downto 0);
    signal aff3 : std_logic_vector(3 downto 0);

    signal x_t : std_logic_vector(4 downto 0);
    signal y_t : std_logic_vector (4 downto 0);
    signal z_temp : std_logic_vector (4 downto 0);
    signal z_sous : std_logic_vector (4 downto 0);
    signal rez : std_logic_vector (3 downto 0);
    signal signe_t : std_logic;
    signal dizaines : unsigned(3 downto 0);
    signal unites : unsigned(3 downto 0);
begin
----------------- ALU 
    nbz <=  rez; 
    x_t <= '0' & x ;
    y_t <= '0'& y ;
    rez <= z_sous(3 downto 0)when signe_t='1' else z_temp(3 downto 0);
    signe <= signe_t;
    with OpCode select
        z_temp <= std_logic_vector(unsigned(x_t) + unsigned(y_t)) when "00",
             std_logic_vector(unsigned(x_t) - unsigned(y_t)) when "01",
             x_t and y_t when "10",
             x_t or y_t when "11",
             (others => '0') when others;
    signe_t <= z_temp(4) when (OpCode = "01" ) else '0';
    z_sous <= std_logic_vector(unsigned(not z_temp)+ 1) when signe_t = '1' else "00000";
-------------------
process(clk)
    variable divFreq : unsigned(18 downto 0) := (others => '0');  -- 19 bits
begin
    if rising_edge(clk) then
        
        if divFreq = 0 then    
            compteur <= compteur + 1; 
         end if;
         divFreq := divFreq + 1;
        end if;
end process;

 aff3 <= std_logic_vector(unsigned(x) mod 10); 
 
 with OpCode select
        aff2 <= "1100" when "00",
                 "1011" when "01",
                 "1110" when "10",
                 "1101" when "11",
             (others => '0') when others;

 dizaines <= unsigned(rez) / 10;
 unites   <= unsigned(rez) mod 10;
  
 aff1 <= std_logic_vector(unsigned(y) mod 10);
 aff0 <= std_logic_vector(unites) when 
    (z_temp(4) = '0' and OpCode = "00") or
    OpCode = "01" or
    OpCode = "10" or
    OpCode = "11" else "1010"; 

  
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
               "0111001" when "1100", -- +
               "1100011" when "1101", -- u
               "0101011" when "1110", -- and
                               
               (others => '1') when others;
      
    with std_logic_vector(compteur) select
        an <= "1110" when "00",
              "1101" when "01",
              "1011" when "10",
              "0111" when "11",
              (others => '1') when others;
               
    
end archiAlu;
