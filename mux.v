// Selects which 6-bit value gets passed to the output.
// When sel is 0, it selects A. When sel is 1, it selects B.
module mux(
    input [5:0] A, [5:0] B, 
    input sel,
    output reg [5:0] Y
);

always @(*) begin
    // Output changes when the inputs change.
     Y = (sel == 1'b0 ? A : B);
end

endmodule