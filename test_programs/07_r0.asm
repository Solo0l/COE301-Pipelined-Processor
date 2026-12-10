# Test 7: R0 is always 0 and is never forwarded
# Output: R1 = 0, R2 = 7, R3 = 7.
        ADDI R0, R0, 5          # ignored
        ADD  R1, R0, R0         # R1 = 0
        ADDI R2, R0, 7
        SUB  R0, R0, R2         # ignored (no write, no forwarding)
        ADD  R3, R0, R2         # R3 = 7
        HALT
