# Test 2: LW and SW
# Input: none. Output: R3 = 7, R4 = 100, R5 = 107, Mem[100] = 7, Mem[101] = 100.
        ADDI R1, R0, 100        # R1 = base address 100
        ADDI R2, R0, 7
        SW   R2, 0(R1)          # Mem[100] = 7
        SW   R1, 1(R1)          # Mem[101] = 100
        LW   R3, 0(R1)          # R3 = 7
        LW   R4, 1(R1)          # R4 = 100
        ADD  R5, R3, R4         # R5 = 107
        LW   R6, -1(R1)         # R6 = Mem[99] = 0
        HALT
