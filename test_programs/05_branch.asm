# Test 5: branches taken and not taken, with dependencies
# Output: R2 = 6 (loop 3+2+1), R5 = 1, R8 = 18; R3, R4, R7 are never written.
        ADDI R1, R0, 3
        ADDI R2, R0, 0
loop:   ADD  R2, R2, R1         # R2 += R1
        ADDI R1, R1, -1
        BNE  R1, R0, loop       # taken 2 times, then not taken
        ADDI R6, R0, 3
        BEQ  R6, R1, bad        # not taken (3 != 0)
        BEQ  R1, R0, ok1        # taken (R1 = 0)
        ADDI R3, R0, 1          # flushed
        ADDI R4, R0, 1          # flushed
ok1:    ADDI R5, R0, 1
        ADDI R6, R0, 9
        BNE  R6, R0, ok2        # taken, R6 forwarded from MEM
bad:    ADDI R7, R0, 1          # flushed
ok2:    ADD  R8, R6, R6         # R8 = 18
        HALT
