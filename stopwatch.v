//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output wire [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] increment;
    wire [5:0] wrap;
    wire [5:0] next;
    wire c1, c2, c3, c4, c5, c6, s59;

    // Full adders chained to increment counter.
    full_adder fa0 (
        .A(state[0]),
        .B(1'b0),
        .Cin(1'b1),
        .Y(increment[0]),
        .Cout(c1)
    );

    full_adder fa1 (
        .A(state[1]),
        .B(1'b0),
        .Cin(c1),
        .Y(increment[1]),
        .Cout(c2)
    );

    full_adder fa2 (
        .A(state[2]),
        .B(1'b0),
        .Cin(c2),
        .Y(increment[2]),
        .Cout(c3)
    );

    full_adder fa3 (
        .A(state[3]),
        .B(1'b0),
        .Cin(c3),
        .Y(increment[3]),
        .Cout(c4)
    );

    full_adder fa4 (
        .A(state[4]),
        .B(1'b0),
        .Cin(c4),
        .Y(increment[4]),
        .Cout(c5)
    );

    full_adder fa5 (
        .A(state[5]),
        .B(1'b0),
        .Cin(c5),
        .Y(increment[5]),
        .Cout(c6)
    );

    // Check if count is 59.
    assign s59 = state[5] & state[4] & state[3] & ~state[2] & state[1] & state[0];

    // Wrap to 0 when count is 59.
    mux mux_wrap (
        .A(increment),
        .B(6'b000000),
        .sel(s59),
        .Y(wrap)
    );

    // If enable is low, count holds.
    mux mux_enable (
        .A(state),
        .B(wrap),
        .sel(en),
        .Y(next)
    );

    // DFFs store 6 bits of count.
    dffasync dff0 (
        .D(next[0]),
        .clk(clk),
        .rst(rst),
        .Q(state[0])
    );

    dffasync dff1 (
        .D(next[1]),
        .clk(clk),
        .rst(rst),
        .Q(state[1])
    );

    dffasync dff2 (
        .D(next[2]),
        .clk(clk),
        .rst(rst),
        .Q(state[2])
    );

    dffasync dff3 (
        .D(next[3]),
        .clk(clk),
        .rst(rst),
        .Q(state[3])
    );

    dffasync dff4 (
        .D(next[4]),
        .clk(clk),
        .rst(rst),
        .Q(state[4])
    );

    dffasync dff5 (
        .D(next[5]),
        .clk(clk),
        .rst(rst),
        .Q(state[5])
    );

endmodule  
   




