LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY ALU IS
    PORT (
        A, B     : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);  -- 8-bit inputs
        op       : IN  STD_LOGIC_VECTOR(2 DOWNTO 0);  -- operation selector
        RESULT   : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);  -- 8-bit result
        CARRYOUT : OUT STD_LOGIC                      -- carry/borrow flag
    );
END ENTITY ALU;

ARCHITECTURE Behavioral OF ALU IS
    SIGNAL temp_result : UNSIGNED(8 DOWNTO 0);  -- 9-bit intermediate result
BEGIN

    PROCESS (A, B, op)
    BEGIN
        CASE op IS

            WHEN "000" =>  -- ADD
                temp_result <= ('0' & UNSIGNED(A)) + ('0' & UNSIGNED(B));

            WHEN "001" =>  -- SUB
                temp_result <= ('0' & UNSIGNED(A)) - ('0' & UNSIGNED(B));

            WHEN "010" =>  -- AND
                temp_result <= ('0' & (UNSIGNED(A) AND UNSIGNED(B)));

            WHEN "011" =>  -- OR
                temp_result <= ('0' & (UNSIGNED(A) OR UNSIGNED(B)));

            WHEN "100" =>  -- XOR
                temp_result <= ('0' & (UNSIGNED(A) XOR UNSIGNED(B)));

            WHEN OTHERS =>  -- DEFAULT: Pass-through A
                temp_result <= ('0' & UNSIGNED(A));

        END CASE;
    END PROCESS;

    -- Output assignments
    RESULT   <= STD_LOGIC_VECTOR(temp_result(7 DOWNTO 0));
    CARRYOUT <= temp_result(8);

END ARCHITECTURE Behavioral;