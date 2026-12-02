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

        signal int_read_adressS     : integer range 0 to 63;
        signal int_write_adressS    : integer range 0 to 63;

        type t_Sequenzspeicher is array (0 to 63) of std_logic_vector (3 downto 0);
        signal speicher:t_Sequenzspeicher;           

begin

    process(write_addressS)          --eine sich ändernde write_adressS wird intern übernommen
    begin
        int_write_adressS <= TO_INTEGER(unsigned(write_addressS));
        inc_writeS <= '0';
    end process;
    
    process(read_addressS)           --eine sich ändernde read_adressS wird intern übernommen
    begin
        int_read_adressS <= TO_INTEGER(unsigned(read_addressS));
    end process;
    
    process(int_read_adressS)       --die geforderten Werte werden an den Ausgängen bereitgelegt
    begin
        matrix_ans <= speicher(int_read_adressS);
        sequenz_comp <= speicher(int_read_adressS);
    end process;
    
    
    process(store_random)           --abspeichern an write_adressS
    begin
        if rising_edge(store_random) then 
            speicher(int_write_adressS) <= LEDout;
            inc_writeS <= '1';
        end if;
    end process;
end Behavioral;
