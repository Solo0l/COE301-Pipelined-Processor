# Test 8: array and procedure
# main fills array[0..7] = 2*(i+3) = 6, 8, ..., 20 at address 100,
# then calls sum(R1 = array address, R2 = number of elements).
# sum returns the result in R5. Output: R5 = R6 = 104 (0x68).
        ADDI R1, R0, 100        # R1 = array address
        ADDI R2, R0, 8          # R2 = n = 8
        ADDI R3, R0, 0          # R3 = i = 0
fill:   ADDI R4, R3, 3          # R4 = i + 3
        ADD  R4, R4, R4         # R4 = 2*(i+3)
        SW   R4, 0(R1)          # array[i] = R4
        ADDI R1, R1, 1          # next address
        ADDI R3, R3, 1          # i++
        BNE  R3, R2, fill       # loop while i != n
        ADDI R1, R0, 100        # parameter 1: array address (R2 = n)
        JAL  sum                # call sum, R15 = return address
        ADD  R6, R5, R0         # R6 = result
        HALT
sum:    ADDI R5, R0, 0          # R5 = 0
sloop:  LW   R7, 0(R1)          # R7 = array[k]
        ADD  R5, R5, R7         # R5 += R7 (load-use stall)
        ADDI R1, R1, 1          # next address
        ADDI R2, R2, -1         # n--
        BNE  R2, R0, sloop
        JR   R15                # return
