// ===== 8x8 multiplier built from 4x4 blocks =====
// p = a[7:0] * b[7:0] -> 16 bits
module mul8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [15:0] p
);
    wire [7:0] q0, q1, q2, q3;
    wire [11:0] a1, a2, a3;

    mul4 u0 (.a(a[3:0]),  .b(b[3:0]),  .p(q0));
    mul4 u1 (.a(a[7:4]),  .b(b[3:0]),  .p(q1));
    mul4 u2 (.a(a[3:0]),  .b(b[7:4]),  .p(q2));
    mul4 u3 (.a(a[7:4]),  .b(b[7:4]),  .p(q3));

    // lowest 4 bits from q0[3:0]
    assign p[3:0] = q0[3:0];

    // align partials (q0 high, q1, q2, q3 shifted) and add
    wire [11:0] t1 = {4'b0, q0[7:4]}; // q0[7:4] placed starting bit4
    wire [11:0] t2 = {4'b0, q1};      // q1 at bit4
    wire [11:0] t3 = {4'b0, q2};      // q2 at bit4
    wire [11:0] t4 = {q3, 4'b0};      // q3 shifted left by 4

    wire [11:0] s1 = t1 + t2;
    wire [11:0] s2 = t3 + t4;
    wire [11:0] s3 = s1 + s2;

    assign p[15:4] = s3[11:0];
endmodule