library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity Sequenzadressierung is
Port 
(
       clk              : in STD_LOGIC;

       inc_writeS       : in STD_LOGIC; 
       inc1_readS       : in STD_LOGIC;
       inc2_readS       : in STD_Logic;
       reset_cntrS      : in STD_LOGIC;
       
  
       read_addressS     : out STD_LOGIC_VECTOR(5 downto 0);
       write_addressS    : out STD_LOGIC_VECTOR(5 downto 0)  
);
end Sequenzadressierung;


architecture Behavioral of Sequenzadressierung is
    signal writeadress  : integer range 0 to 63;
    signal readadress   : integer range 0 to 63;
    
    begin
    
    process(reset_cntrS)
    begin
        if rising_edge(reset_cntrS) then
            writeadress <= 0;
            readadress <= 0;
        end if;
    end process;
    
    process(inc_writeS, inc1_readS, inc2_readS)
    begin
        if rising_edge(inc_writeS) then
            writeadress <= writeadress + 1;
        end if;
        if rising_edge(inc1_readS) then
            readadress <= readadress + 1;
        end if;
        if rising_edge(inc2_readS) then
            readadress <= readadress + 1;
        end if;
    end process;
    
    write_addressS <=std_logic_vector(to_unsigned(writeadress,6));
    read_addressS <=std_logic_vector(to_unsigned(readadress, 6));
    
end Behavioral;