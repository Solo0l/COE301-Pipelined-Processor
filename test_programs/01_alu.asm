# Test 1: ALU instructions (R-type and I-type)
# Input: none. Output: registers below.
        ADDI R1, R0, 5          # R1 = 5
        ADDI R2, R0, -1         # R2 = 0xFFFFFFFF (sign extension)
        ORI  R3, R0, 0xFFFF     # R3 = 0x0000FFFF (zero extension)
        ANDI R4, R2, 0x8000     # R4 = 0x00008000
        XORI R5, R2, 0x00FF     # R5 = 0xFFFFFF00
        SLTI R6, R2, 0          # R6 = 1  (-1 < 0 signed)
        SLTIU R7, R1, -1        # R7 = 1  (5 < 0xFFFFFFFF unsigned)
        LUI  R8, 0x1234         # R8 = 0x12340000
        ORI  R8, R8, 0x5678     # R8 = 0x12345678
        SLL  R9, R1, 4          # R9 = 0x50
        SRA  R10, R2, 4         # R10 = 0xFFFFFFFF
        SRL  R11, R2, 28        # R11 = 0xF
        ROR  R12, R8, 8         # R12 = 0x78123456
        ADD  R13, R8, R1        # R13 = 0x1234567D
        SUB  R14, R13, R1       # R14 = 0x12345678
        SLT  R1, R2, R6         # R1 = 1  (-1 < 1 signed)
        SLTU R3, R2, R6         # R3 = 0  (0xFFFFFFFF < 1 unsigned is false)
        AND  R4, R8, R5         # R4 = 0x12345600
        OR   R5, R9, R11        # R5 = 0x5F
        XOR  R6, R8, R14        # R6 = 0
        NOR  R7, R0, R0         # R7 = 0xFFFFFFFF
        SUB  R0, R0, R14        # write to R0 is ignored
        ADD  R15, R0, R0        # R15 = 0
        HALT
