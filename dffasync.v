// Stores one bit of data.
// The rst is asynchronous, so Q clears when rst is high.
// When rst is low, Q loads D on rising edge of clk.
module dffasync (
    input D, clk, rst,
    output reg Q
);

// Start at zero for sim.
initial begin
    Q <= 0;
end

always@(posedge clk or posedge rst) begin
    if (rst) 
        Q <= 0;
    else
        Q <= D;
end

endmodule