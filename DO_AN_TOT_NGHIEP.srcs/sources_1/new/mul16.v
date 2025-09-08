// ===== 16x16 multiplier built from 8x8 blocks =====
// Top-level unsigned multiplier to use in CPU
module mul16 (
    input  wire [15:0] a,
    input  wire [15:0] b,
    output wire [31:0] p
);
    wire [15:0] q0, q1, q2, q3;
    wire [23:0] s1, s2, s3;

    mul8 u0 (.a(a[7:0]),   .b(b[7:0]),   .p(q0));
    mul8 u1 (.a(a[15:8]),  .b(b[7:0]),   .p(q1));
    mul8 u2 (.a(a[7:0]),   .b(b[15:8]),  .p(q2));
    mul8 u3 (.a(a[15:8]),  .b(b[15:8]),  .p(q3));

    // lower 8 bits directly
    assign p[7:0] = q0[7:0];

    // align and add partials:
    wire [23:0] t1 = {8'b0, q0[15:8]}; // q0 high part placed at bit8
    wire [23:0] t2 = {8'b0, q1};       // q1 at bit8
    wire [23:0] t3 = {8'b0, q2};       // q2 at bit8
    wire [23:0] t4 = {q3, 8'b0};       // q3 shifted left by 8

    wire [23:0] a1 = t1 + t2;
    wire [23:0] a2 = t3 + t4;
    wire [23:0] a3 = a1 + a2;

    assign p[31:8] = a3[23:0];
endmodule