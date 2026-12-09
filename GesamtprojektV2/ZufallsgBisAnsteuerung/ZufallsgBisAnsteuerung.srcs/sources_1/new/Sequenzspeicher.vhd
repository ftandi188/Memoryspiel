library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Sequenzspeicher is
Port (
       clk         : in  STD_LOGIC;
       
       LEDout           : in STD_LOGIC_VECTOR(3 downto 0);--LEDout sind die untersten 4-Bit von Zufallsgenerator
       store_random     : in STD_LOGIC;
       read_addressS     : in STD_LOGIC_VECTOR(5 downto 0);
       write_addressS    : in STD_LOGIC_VECTOR(5 downto 0);


       inc_writeS       : out STD_LOGIC;
       sequenz_comp     : out STD_LOGIC_VECTOR(3 downto 0);
       matrix_ans       : out STD_LOGIC_VECTOR(3 downto 0)   
);
end Sequenzspeicher;


architecture Behavioral of Sequenzspeicher is
    type t_Sequenzspeicher is array (0 to 63) of std_logic_vector(3 downto 0);
    signal speicher:t_Sequenzspeicher := (others => (others => '0'));
begin

    -- Schreiben (synchron) und inc_writeE-Impuls
    process(clk)
    begin
        if rising_edge(clk) then
            inc_writeS <= '0';                  -- Standardwert: kein Impuls
            if store_random = '1' then
                speicher(to_integer(unsigned(write_addressS))) <= LEDout;
                inc_writeS <= '1';              -- 1 Takt High nach dem Speichern
            end if;
        end if;
    end process;

    -- Lesen (asynchron)
    matrix_ans <= speicher(to_integer(unsigned(read_addressS)));
    sequenz_comp <= speicher(to_integer(unsigned(read_addressS)));

end Behavioral;
