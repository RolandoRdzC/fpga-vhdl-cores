LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY debounce IS
  GENERIC(
    CYCLES : INTEGER := 5000
  );
  PORT(
    clk     : IN  STD_LOGIC;
    reset_n : IN  STD_LOGIC;
    button  : IN  STD_LOGIC;
    result  : OUT STD_LOGIC
  );
END debounce;

ARCHITECTURE logic OF debounce IS
  SIGNAL flipflops   : STD_LOGIC_VECTOR(1 DOWNTO 0);
  SIGNAL counter_set : STD_LOGIC;
BEGIN
  counter_set <= flipflops(0) xor flipflops(1);

  PROCESS(clk, reset_n)
    VARIABLE count : INTEGER RANGE 0 TO CYCLES;
  BEGIN
    IF(reset_n = '0') THEN
      flipflops <= "00";
      result <= '0';
      count := 0;
    ELSIF(clk'EVENT and clk = '1') THEN
      flipflops(0) <= button;
      flipflops(1) <= flipflops(0);

      IF(counter_set = '1') THEN
        count := 0;
      ELSIF(count < CYCLES) THEN
        count := count + 1;
      ELSE
        result <= flipflops(1);
      END IF;
    END IF;
  END PROCESS;
END logic;