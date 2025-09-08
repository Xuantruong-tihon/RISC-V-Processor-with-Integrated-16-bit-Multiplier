// mul16.v
// Hierarchical unsigned array multiplier 16x16 -> 32
// Modules: ha (half adder), mul2, mul4, mul8, mul16 (top)
// Author: (for thesis) - cleaned and ready to integrate

`timescale 1ns/1ps

// ===== half adder =====
module ha (
    input  wire a,
    input  wire b,
    output wire s, // sum
    output wire c  // carry
);
    assign s = a ^ b;
    assign c = a & b;
endmodule