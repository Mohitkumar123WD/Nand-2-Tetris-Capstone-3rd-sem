// Roll number 2501730421 -> K = 21
// Screen base = 16384; Row 21 start = 16384 + (21 * 32) = 17056
// Draws a 32-pixel (2-word) wide by 20-row tall black box while KBD != 0,
// and clears it to white when KBD == 0.

(LOOP)
    @KBD
    D=M
    @DRAW_BLACK
    D;JNE
    @DRAW_WHITE
    0;JMP

(DRAW_BLACK)
    @17056
    D=A
    @addr
    M=D
    @20
    D=A
    @rows
    M=D

(BLACK_ROW)
    @addr
    A=M
    M=-1        // First 16 pixels black
    @addr
    M=M+1
    A=M
    M=-1        // Next 16 pixels black

    @31         // Already incremented addr by 1; +31 reaches next row (+32 total)
    D=A
    @addr
    M=D+