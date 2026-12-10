# Test 6: J, JAL, JR (1-cycle jump delay) and JR hazards
# Output: R1 = 3, R2 = 7, R6 = 14, R7 = 5, R15 = 13; R9 is never written.
        ADDI R1, R0, 3
        JR   R1                 # R1 still in EX -> stall 1 cycle, then jump to 3
        ADDI R9, R0, 99         # skipped
        ADDI R2, R0, 7
        ADDI R3, R0, 8
        JR   R3                 # R3 forwarded from MEM -> jump to 8
        ADDI R9, R0, 98         # skipped
        ADDI R9, R0, 97         # skipped
        ADDI R4, R0, 40
        ADDI R5, R0, 14
        SW   R5, 0(R4)
        LW   R6, 0(R4)          # R6 = 14
        JAL  proc               # call, R15 = 13
        J    end                # after return
proc:   ADDI R7, R0, 5
        JR   R15                # return to 13
        ADDI R9, R0, 96         # skipped
end:    HALT
