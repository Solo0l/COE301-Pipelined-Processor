# Test 9: data from a data memory image + stack + nested calls
# Data image (09_data_max_data.hex): Mem[0] = n = 6, Mem[1..6] = 12, -5, 40, 7, 40, 3
# main calls max(R1 = address, R2 = n). max saves R15 on the stack and calls
# bigger(a, b) for each element. Result stored at Mem[50]. Output: R5 = R6 = 40.
        LUI  R14, 0             # stack pointer SP = R14
        ORI  R14, R14, 1000     # SP = 1000 (stack grows down)
        LW   R2, 0(R0)          # R2 = n
        ADDI R1, R0, 1          # R1 = address of the first element
        JAL  max
        SW   R5, 50(R0)         # Mem[50] = max
        LW   R6, 50(R0)         # R6 = 40
        HALT
max:    ADDI R14, R14, -1       # push R15
        SW   R15, 0(R14)
        LW   R5, 0(R1)          # R5 = first element
mloop:  ADDI R1, R1, 1
        ADDI R2, R2, -1
        BEQ  R2, R0, mdone
        LW   R3, 0(R1)
        JAL  bigger             # R5 = bigger(R5, R3)
        J    mloop
mdone:  LW   R15, 0(R14)        # pop R15
        ADDI R14, R14, 1
        JR   R15
bigger: SLT  R4, R5, R3         # R4 = (R5 < R3)
        BEQ  R4, R0, keep
        ADD  R5, R3, R0         # R5 = R3
keep:   JR   R15
