//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output wire [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] decrement;
    wire [5:0] count;
    wire [5:0] hold;
    wire [5:0] next;
    wire s0;

    // Toggle a bit when all lower bits are 0.
    assign decrement[0] = ~state[0];
    assign decrement[1] = state[1] ^ ~state[0];
    assign decrement[2] = state[2] ^ (~state[1] & ~state[0]);
    assign decrement[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
    assign decrement[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
    assign decrement[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

    // Detects when timer is 0.
    assign s0 = ~(state[5] | state[4] | state[3] | state[2] | state[1] | state[0]);

    // Keep the timer at zero instead of wrapping.
    mux zero_guard (
        .A(decrement),
        .B(6'b000000),
        .sel(s0),
        .Y(count)
    );

    // Pause when en is low.
    mux enable_mux (
        .A(state),
        .B(count),
        .sel(en),
        .Y(hold)
    );

    // Load has priority over run and hold.
    mux load_mux (
        .A(hold),
        .B(load_value),
        .sel(load),
        .Y(next)
    );

    // Dffs store 6 bits of count.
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
