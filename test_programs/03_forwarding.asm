# Test 3: forwarding (no stalls)
# Output: R2 = 10, R3 = 5, R4 = 15, R5 = 42, Mem[0] = 42.
        ADDI R1, R0, 5          # R1 = 5
        ADD  R2, R1, R1         # R1 forwarded from MEM stage -> R2 = 10
        SUB  R3, R2, R1         # R2 from MEM, R1 from WB -> R3 = 5
        ADD  R4, R1, R2         # R1 from register file, R2 from WB -> R4 = 15
        ADD  R5, R3, R4         # R5 = 20
        ADDI R5, R5, 1          # R5 = 21
        ADD  R5, R5, R5         # R5 = 42
        SW   R5, 0(R0)          # store data forwarded -> Mem[0] = 42
        HALT
