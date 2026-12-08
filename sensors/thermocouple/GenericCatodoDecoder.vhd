library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity GenericCatodoDecoder is
    generic ( N : integer := 4 );
    port (
        SEL : in integer range 0 to N-1;
        CAT : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end GenericCatodoDecoder;

architecture Behavioral of GenericCatodoDecoder is
begin
    process(SEL)
    begin
        CAT <= (others => '1'); 
        CAT(SEL) <= '0';        
    end process;
end Behavioral;