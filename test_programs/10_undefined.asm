# Test 10: undefined opcodes must act as NOP
# Each .word has Rs=1, Rt=2, Rd=3, Imm=3, so a wrong decode would write R2/R3 or jump.
# Output: only R1 = 5 and R4 = 9 are written.
        ADDI R1, R0, 5
        .word 0x08123003   # undefined opcode 0x08
        .word 0x0F123003   # undefined opcode 0x0F
        .word 0x11123003   # undefined opcode 0x11
        .word 0x17123003   # undefined opcode 0x17
        .word 0x1D123003   # undefined opcode 0x1D
        .word 0x1F123003   # undefined opcode 0x1F
        .word 0x22123003   # undefined opcode 0x22
        .word 0x2F123003   # undefined opcode 0x2F
        .word 0x32123003   # undefined opcode 0x32
        .word 0x3F123003   # undefined opcode 0x3F
        .word 0x41123003   # undefined opcode 0x41
        .word 0x4F123003   # undefined opcode 0x4F
        .word 0x52123003   # undefined opcode 0x52
        .word 0x5F123003   # undefined opcode 0x5F
        .word 0x60123003   # undefined opcode 0x60
        .word 0xFF123003   # undefined opcode 0xFF
        ADDI R4, R0, 9
        HALT
