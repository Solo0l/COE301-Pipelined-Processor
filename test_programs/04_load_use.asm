# Test 4: load-use stalls (1 cycle each)
# Output: R4 = 18, R7 = 1, R8 = 2, R11 = 4, R10 not written, Mem[41] = 9.
        ADDI R1, R0, 40
        ADDI R2, R0, 9
        SW   R2, 0(R1)          # Mem[40] = 9
        LW   R3, 0(R1)          # R3 = 9
        ADD  R4, R3, R3         # stall 1 cycle -> R4 = 18
        LW   R5, 0(R1)
        SW   R5, 1(R1)          # stall (store data from LW) -> Mem[41] = 9
        LW   R6, 1(R1)
        BNE  R6, R2, skip1      # stall, not taken
        ADDI R7, R0, 1
        ADDI R8, R0, 2
skip1:  LW   R9, 0(R1)
        BEQ  R9, R2, skip2      # stall, taken
        ADDI R10, R0, 3         # flushed (never written)
skip2:  ADDI R11, R0, 4
        HALT
