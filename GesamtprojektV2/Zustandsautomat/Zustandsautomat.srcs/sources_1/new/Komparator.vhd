library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Komparator is
port(
    clk             : in STD_LOGIC;
    en_komp         : in STD_LOGIC;
    sequenz_comp    : in STD_LOGIC_VECTOR(3 downto 0);
    eingabe_comp    : in STD_LOGIC_VECTOR(3 downto 0);
    
    equal       : out STD_LOGIC;
    inc2_readS  : out STD_LOGIC;
    inc_readE   : out std_logic
);
end Komparator;


architecture Behavioral of Komparator is
    signal intern_equal : std_logic := '1';
    signal toggle       : std_logic := '0';
    signal en_komp_old  : std_logic := '0';
begin


process(clk)
begin
    if rising_edge(clk) then
        if en_komp = '1' and en_komp_old = '0' then
            intern_equal <= '1';
        end if;
        en_komp_old <= en_komp;   
    
        if en_komp = '1' then
        
            if sequenz_comp /= eingabe_comp then
                intern_equal <= '0';
            end if;
        
            if toggle = '0' then
                inc2_readS <= '0';
                inc_readE <= '0';
                toggle <= '1';
            end if;
            if toggle = '1' then
                inc2_readS <= '1';
                inc_readE <= '1';
                toggle <= '0';
            end if;
        else
            inc2_readS  <= '0';
            inc_readE   <= '0';
            toggle      <= '0';
        end if;
    end if;
end process;

equal <= intern_equal;

end Behavioral;