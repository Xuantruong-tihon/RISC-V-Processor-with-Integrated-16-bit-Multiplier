// ===== 2x2 multiplier (unsigned) =====
// computes product = a * b  (a[1:0] * b[1:0]) -> 4 bits
module mul2 (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire [3:0] p
);
    // partial products
    wire pp00 = a[0] & b[0];
    wire pp01 = a[0] & b[1];
    wire pp10 = a[1] & b[0];
    wire pp11 = a[1] & b[1];

    wire s0, c0, s1, c1;

    assign p[0] = pp00;

    // add pp01 and pp10 -> stage middle
    ha ha0 (.a(pp01), .b(pp10), .s(s0), .c(c0));

    // add pp11 and carry from previous -> produce p[2] and p[3]
    ha ha1 (.a(pp11), .b(c0), .s(s1), .c(c1));

    assign p[1] = s0;
    assign p[2] = s1;
    assign p[3] = c1;
endmodule