// ===== 4x4 multiplier built from 2x2 blocks =====
// p = a[3:0] * b[3:0] -> 8 bits
module mul4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [7:0] p
);
    wire [3:0] q0, q1, q2, q3; // outputs of mul2 blocks (4 bits each)
    wire [5:0] sum1, sum2, sum3; // intermediate sums (width chosen for safety)

    // quadrant multipliers
    mul2 u0 (.a(a[1:0]), .b(b[1:0]), .p(q0));
    mul2 u1 (.a(a[3:2]), .b(b[1:0]), .p(q1));
    mul2 u2 (.a(a[1:0]), .b(b[3:2]), .p(q2));
    mul2 u3 (.a(a[3:2]), .b(b[3:2]), .p(q3));

    // align and add:
    // low 2 bits come from q0[1:0]
    assign p[1:0] = q0[1:0];

    // shift q0 high part, q1, q2, q3 appropriately and add
    // q0[3:2] -> contributes at bits [3:2] (as upper of q0)
    // q1 (4-bit) shifted by 2 (i.e., placed starting at bit2)
    // q2 (4-bit) shifted by 2
    // q3 shifted by 4

    wire [5:0] t1 = {2'b00, q0[3:2]};       // placed at bits [3:2] -> as 6-bit number
    wire [5:0] t2 = {2'b00, q1};            // q1 aligned at bit2
    wire [5:0] t3 = {2'b00, q2};            // q2 aligned at bit2
    wire [5:0] t4 = {q3, 2'b00};            // q3 shifted left by 2 (into bits [5:2])

    // first add t1 + t2
    wire [5:0] a1 = t1 + t2;
    // add t3 + t4
    wire [5:0] a2 = t3 + t4;
    // final add
    wire [5:0] a3 = a1 + a2;

    // place upper bits to p[7:2]
    assign p[7:2] = a3[5:0];
endmodule