LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY counter IS
  PORT (
    clk_i : IN STD_LOGIC;
    rst_ni : IN STD_LOGIC;
    count_o : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
  );
END ENTITY counter;

ARCHITECTURE rtl OF counter IS

  SIGNAL count_reg : unsigned(7 DOWNTO 0);

BEGIN

  count_o <= STD_LOGIC_VECTOR(count_reg);

  PROCESS (clk_i)
  BEGIN
    IF rising_edge(clk_i) THEN
      IF rst_ni = '1' THEN
        count_reg <= (OTHERS => '0');
      ELSE
        count_reg <= count_reg + 1;
      END IF;
    END IF;
  END PROCESS;

END ARCHITECTURE;