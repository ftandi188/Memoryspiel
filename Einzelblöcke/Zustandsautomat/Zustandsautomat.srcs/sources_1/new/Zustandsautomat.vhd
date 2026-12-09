library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Zustandsautomat is
    port ( 
        clk             : in  std_logic;
        
        sig_begin       : in  std_logic;
        en_random       : out std_logic;
        store_random    : out std_logic;
        reset_cntrS     : out std_logic;
        
        read_addressS   : in std_logic_vector(5 downto 0);
        write_addressS  : in std_logic_vector(5 downto 0);
    
    
    );
end Zustandsautomat;

architecture Behavioral of Zustandsautomat is

begin


end Behavioral;
