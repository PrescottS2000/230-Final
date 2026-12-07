//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output reg [5:0] state     //6-bits to represent the highest number 59
);


always @(posedge clk or posedge rst)
begin
    if (rst)
        state <= 6'd0;

    else if (load)
        state <= load_value;

    else if (en)
    begin
        if (state > 0)
            state <= state - 6'd1;
        else
            state <= 6'd0;
    end
end

endmodule
