library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity BinaryToDecimal is
    port(
        DATA : in  STD_LOGIC_VECTOR(9 downto 0); -- Dato binario puro (0 a 1023)
        ONE  : out STD_LOGIC_VECTOR(3 downto 0); -- Unidades
        TEN  : out STD_LOGIC_VECTOR(3 downto 0); -- Decenas
        HUN  : out STD_LOGIC_VECTOR(3 downto 0); -- Centenas
        THO  : out STD_LOGIC_VECTOR(3 downto 0)  -- Millares
    );
end BinaryToDecimal;

architecture Behavioral of BinaryToDecimal is
begin
    process(DATA)
        -- Variables temporales para el algoritmo Double Dabble
        variable temp : STD_LOGIC_VECTOR(9 downto 0);
        variable bcd  : UNSIGNED(15 downto 0);
    begin
        -- Inicializamos las variables
        temp := DATA;
        bcd  := (others => '0');

        -- El ciclo se repite por la cantidad de bits de entrada (10 bits)
        for i in 0 to 9 loop
            
            -- Paso 1: Revisar si algún dígito BCD es mayor o igual a 5.
            -- Si lo es, sumamos 3.
            if bcd(3 downto 0) > 4 then
                bcd(3 downto 0) := bcd(3 downto 0) + 3;
            end if;
            
            if bcd(7 downto 4) > 4 then
                bcd(7 downto 4) := bcd(7 downto 4) + 3;
            end if;
            
            if bcd(11 downto 8) > 4 then
                bcd(11 downto 8) := bcd(11 downto 8) + 3;
            end if;
            
            if bcd(15 downto 12) > 4 then
                bcd(15 downto 12) := bcd(15 downto 12) + 3;
            end if;

            -- Paso 2: Corrimiento a la izquierda (Shift Left)
            -- Desplazamos todo el registro BCD y metemos el bit más significativo de temp
            bcd := bcd(14 downto 0) & temp(9);
            
            -- Desplazamos temp a la izquierda
            temp := temp(8 downto 0) & '0';
            
        end loop;

        -- Al terminar el ciclo, separamos el resultado en los 4 puertos
        ONE <= std_logic_vector(bcd(3 downto 0));
        TEN <= std_logic_vector(bcd(7 downto 4));
        HUN <= std_logic_vector(bcd(11 downto 8));
        THO <= std_logic_vector(bcd(15 downto 12));
        
    end process;
end Behavioral;