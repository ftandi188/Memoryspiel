library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AnsteuerungLEDMatrix is
Port 
( 
    clk         : in STD_LOGIC;
    en_LED      : in STD_LOGIC;
    matrix_ans  : in STD_LOGIC_VECTOR(3 downto 0);
 
 
    inc1_readS: out std_logic;
    
    ledspalte3: out std_logic;
    ledspalte2: out std_logic;
    ledspalte1: out std_logic;
    ledspalte0: out std_logic;
 
    ledzeile3: out std_logic;
    ledzeile2: out std_logic;
    ledzeile1: out std_logic;
    ledzeile0: out std_logic
);
end AnsteuerungLEDMatrix;

architecture Behavioral of AnsteuerungLEDMatrix is
    signal cnt : integer range 0 to 49999999 := 0;
begin
process(matrix_ans, en_LED)
    variable spalte : STD_LOGIC_VECTOR (3 downto 0);        --Bit c <==> Spalte c ; Active Low
    variable zeile  : STD_LOGIC_VECTOR (3 downto 0);        --Bit r <==> Spalte r ; Active High

    variable spalte2bit: STD_LOGIC_VECTOR (1 downto 0);
    variable zeile2bit : STD_LOGIC_VECTOR (1 downto 0);

begin

        if en_LED='1' then          
            
            zeile2bit := matrix_ans(3 downto 2);
            spalte2bit := matrix_ans(1 downto 0);      
 
        case spalte2bit is                  --Spalten sind active Low (Kathoden angeschlossen)
            when "00" =>  spalte := "1110";     --Spalte 0
            when "01" =>  spalte := "1101";     --Spalte 1
            when "10" =>  spalte := "1011";     --Spalte 2
            when "11" =>  spalte := "0111";     --Spalte 3
            when others => spalte := "1111";
        end case;
    
        case zeile2bit is                   --Zeilen sind active High (Anoden angeschlossen)
            when "00" => zeile := "0001";       --Zeile 0
            when "01" => zeile := "0010";       --Zeile 1
            when "10" => zeile := "0100";       --Zeile 2
            when "11" => zeile := "1000";       --Zeile 3
            when others => zeile := "0000";
        end case;
               
        ledspalte3 <= spalte(3);
        ledspalte2 <= spalte(2);
        ledspalte1 <= spalte(1);
        ledspalte0 <= spalte(0);
 
        ledzeile3 <= zeile(3);
        ledzeile2 <= zeile(2);
        ledzeile1 <= zeile(1);
        ledzeile0 <= zeile(0);
 
        else            --wenn enable 0 ist
            ledspalte3 <= '1';
            ledspalte2 <= '1';
            ledspalte1 <= '1';
            ledspalte0 <= '1';
 
            ledzeile3 <= '0';
            ledzeile2 <= '0';
            ledzeile1 <= '0';
            ledzeile0 <= '0';
        end if;
end process;


process(clk)
begin
    if rising_edge(clk) then
        inc1_readS <= '0';
        
        if cnt = 49999999 then      --0,5s Takt
            cnt <= 0;
            inc1_readS <= '1';
        else
            cnt <= cnt + 1;
        end if;
    end if; 
end process; 

end Behavioral;
