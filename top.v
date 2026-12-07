module top 
(
    input clk,           // 100 MHz
    input btnC,          // reset
    input [15:0] sw,     // switches
    output [15:0] led,    //LEDs
    output [3:0] an,     //Outputs for 7-segment display
    output [6:0] seg     //Outputs for 7-segment display
);

/******** DO NOT MODIFY ********/
wire clk_1Hz;       //Generate Internal 1Hz Clock
wire btnC_1Hz;     //Stretch load signal

//If running simulation, output clock frequency is 100MHz, else 1Hz
`ifndef SYNTHESIS
    assign clk_1Hz = clk;
`else
    clk_div #(.INPUT_FREQ(100_000_000), .OUTPUT_FREQ(1)) clk_div_1Hz 
    (.iclk(clk) , .rst(btnC) , .oclk(clk_1Hz));
`endif

// Check stopwatch/timer frequency
initial begin
`ifndef SYNTHESIS
    $display("Stopwatch/Timer Frequency set to 100MHz");
`else
    $display("Stopwatch/Timer Frequency set to 1Hz");
`endif
end

//Seven Segment Display Interface
seven_segment_inf seven_segment_inf_inst (.clk(clk), .rst(btnC), .count(count) , .anode(an), .segs(seg));
/********************************/
wire mode;
wire run;
wire load;
wire [5:0] load_value;

assign mode       = sw[0];
assign run        = sw[1];
assign load       = sw[2];
assign load_value = sw[15:10];

wire [5:0] stopwatch_count;
wire [5:0] timer_count;
wire [5:0] count;


/******* INITIALIZE STOPWATCH AND TIMER MODULE ***********/

wire stopwatch_en;
wire timer_en;

wire [5:0] stopwatch_count;
wire [5:0] timer_count;

// stopwatch enabled only in stopwatch mode
assign stopwatch_en = (~mode) & run;

// timer enabled only in timer mode,
// and only when not loading
assign timer_en = mode & run & (~load);

// Decide which count appears on display
wire [5:0] count = (mode) ? timer_count
                          : stopwatch_count;

// Stopwatch Module Instance
stopwatch stopwatch_inst(
    .clk(clk_1Hz),
    .rst(btnC),
    .en(stopwatch_en),
    .state(stopwatch_count)
);

// Timer Module Instance
timer timer_inst(
    .clk(clk_1Hz),
    .rst(btnC),
    .en(timer_en),
    .load(load),
    .load_value(load_value),
    .state(timer_count)
);

// LEDs
assign led[15:10] = timer_count;
assign led[8:3]   = stopwatch_count;

assign led[2:0] = 3'b000;
assign led[9]   = 1'b0;

// Control signals


//Stopwatch Module Instance
//Use "clk_1Hz" as clock signal to stopwatch and timer modules


//Timer Module Instance
//Use "clk_1Hz" as clock signal to stopwatch and timer modules


endmodule