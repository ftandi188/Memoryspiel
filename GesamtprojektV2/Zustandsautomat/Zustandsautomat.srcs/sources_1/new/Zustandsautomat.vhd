library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Zustandsautomat is
    port ( 
        clk             : in  std_logic;
        
        sig_begin       : in  std_logic;        --von Starttaster
        en_random       : out std_logic;        --zu Zufallsgenerator
        store_random    : out std_logic;        --zu Sequenzspeicher
        reset_cntrS     : out std_logic;        --zu Sequenzadressierung
        
        read_addressS   : in std_logic_vector(5 downto 0);      --von Sequenzadressierung
        write_addressS  : in std_logic_vector(5 downto 0);      --von Sequenzadressierung
        
        en_LED          : out std_logic;        --zu Matrixansteuerung
        en_komp         : out std_logic;        --zu Komparator
        equal           : in std_logic;         --von Komparator
        
        inc_cntr        : out std_logic;        --zu Rundenzaehler
        en_player1      : out std_logic;        --zu Rundenzaehler
        en_player2      : out std_logic;        --zu Rundenzaehler
    
        read_addressE   : in std_logic_vector(5 downto 0);      --von Eingabeadressierung
        write_addressE  : in std_logic_vector(5 downto 0);      --von Eingabeadressierung
        reset_cntrE     : out std_logic;                        --zu Eingabeadressierung
        
        en_scan         : out std_logic;        --zu Scanning
        en_7seg         : out std_logic;        --zur 7Segment-Anzeige
        reset_cntrR     : out std_logic;        --zum Rundenzähler
        
        change_pl       : out std_logic
    );
end Zustandsautomat;


architecture Behavioral of Zustandsautomat is
    type t_state is (
        IDLE,
        RESET_COUNTERS,
        GENERATE_SEQUENCE,
        SHOW_SEQUENCE,
        WAIT_PLAYER_INPUT,
        DELAY,
        RESET_FOR_COMPARE,
        COMPARE,
        EVALUATE,
        PLAYER_CHANGE,
        GAME_OVER
    );
    signal state : t_state := IDLE;
    
    signal cnt : integer range 0 to 200000000 := 0;
    signal en_7seg_intern   : std_logic := '1';
    
    signal sequence_length  : unsigned(5 downto 0) := "000100";     --Startwert 4
    signal player2_active   : std_logic := '0';
    signal is_equal         : std_logic := '0';
    
    signal toggle       : std_logic := '0';
begin


process(clk)
begin
    if rising_edge(clk) then
    
        en_random <= '0';       --default-Werte, nur die im jeweiligen Zustand benötigten Signale werden auf 1 gesetzt
        store_random <= '0';
        reset_cntrS <= '0';
        en_LED <= '0';
        en_komp <= '0';
        inc_cntr <= '0';
        en_player1 <= '0';
        en_player2 <= '0';
        reset_cntrE <= '0';
        en_scan <= '0';
        reset_cntrR <= '0';
        --en_7seg <= '1';         --als einziges Signal per default aktiv
        --hier nicht mit aufführen, da en_7seg als impliziter Prozess bereits getrieben wird
        
        case state is
            when IDLE =>
                if sig_begin = '1' then         --oder 0, je nachdem ob Pullup oder Pulldown
                    sequence_length <= to_unsigned(4,6);    --Initialisierung
                    player2_active <= '0';                  --Initialisierung
                                                            --(wenn man eine zweite Runde spielen will)
                    state <= RESET_COUNTERS;
                end if;
            
            
            when RESET_COUNTERS =>
                reset_cntrS <= '1';
                reset_cntrE <= '1';
                if toggle = '0' then
                    toggle <= '1';
                else
                    toggle <= '0';
                    state <= GENERATE_SEQUENCE;
                end if;
            
            
            when GENERATE_SEQUENCE =>
                en_random <= '1';
                
                if unsigned(write_addressS) < unsigned(sequence_length) then
                    if toggle = '0' then
                        store_random <= '0';
                        toggle <= '1';
                    else
                        store_random <= '1';
                        toggle <= '0';
                    end if;
                else
                    toggle <= '0';
                    state <= SHOW_SEQUENCE;
                end if;
            
            
            when SHOW_SEQUENCE =>
                en_LED <= '1';
                if unsigned(read_addressS) = unsigned(sequence_length) then
                    state <= WAIT_PLAYER_INPUT;
                end if;
            
            
            when WAIT_PLAYER_INPUT =>
                en_scan <= '1';
                if unsigned(write_addressE) = unsigned(sequence_length) then
                    state <= DELAY;
                end if;
            
            
            when DELAY =>
                if cnt = 99999999 then
                    cnt <= 0;
                    state <= RESET_FOR_COMPARE;
                else
                    cnt <= cnt + 1;
                end if;
               
                
            when RESET_FOR_COMPARE =>
                reset_cntrS <= '1';
                reset_cntrE <= '1';
                if toggle = '0' then
                    toggle <= '1';
                else
                    toggle <= '0';
                    state <= COMPARE;
                end if;
                
                
            when COMPARE =>
                en_komp <= '1';
                if unsigned(read_addressS) = unsigned(sequence_length) then
                    is_equal <= equal;
                    state <= EVALUATE;
                end if;
            
            
            when EVALUATE =>
                if is_equal = '1' and player2_active = '0' then
                    en_player1 <= '1';
                    inc_cntr <= '1';
                    sequence_length <= sequence_length + 1;
                    state <= RESET_COUNTERS;
                                        
                elsif is_equal = '0' and player2_active = '0' then
                    player2_active <= '1';
                    sequence_length <= to_unsigned(4,6);
                    state <= PLAYER_CHANGE;
                                        
                elsif is_equal = '1' and player2_active = '1' then
                    en_player2 <= '1';
                    inc_cntr <= '1';
                    sequence_length <= sequence_length + 1;
                    state <= RESET_COUNTERS;
                                        
                else
                    state <= GAME_OVER;
                end if;
                 
            
            when PLAYER_CHANGE =>
                change_pl <= '1';
                if cnt = 200000000 then
                    cnt <= 0;
                    change_pl <= '0';
                    state <= RESET_COUNTERS;
                else
                    cnt <= cnt + 1;
                end if;
            
                    
            when GAME_OVER =>
                if cnt = 99999999 then      --im 1s Takt die 7Seg-Anzeige ein- bzw. ausschalten
                    cnt <= 0;               
                    if en_7seg_intern = '1' then
                        en_7seg_intern <= '0';
                    else
                        en_7seg_intern <= '1';
                    end if;
                    --en_7seg <= en_7seg_intern;    hier nicht, es würde noch der alte Wert zugewiesen werden
                else                                --, da es ein Signal ist! als impliziten Prozess machen!
                    cnt <= cnt + 1;
                end if;
                
                if sig_begin = '1' then         --oder 0, je nachdem ob Pullup oder Pulldown (es ist Pulldown)
                    cnt <= 0;
                    en_7seg_intern <= '1';
                    reset_cntrR <= '1';
                    
                    state <= IDLE;
                end if;
        end case;
    end if;
end process;      
        
en_7seg <= en_7seg_intern;

end Behavioral;
