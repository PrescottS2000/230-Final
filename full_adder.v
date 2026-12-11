// Adds three one-bit inputs.
// Produces a sum and a carry.
module full_adder(
    input A, B, Cin,
    output Y, Cout
);
    wire Sum;

    // XOR gates produce the sum.
    // The carry is high when at least two inputs are high.
    assign Sum = A ^ B;
    assign Y = Sum ^ Cin;
    assign Cout = (Sum & Cin) | (A & B);

endmodule