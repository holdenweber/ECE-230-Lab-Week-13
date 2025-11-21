// Implement one-hot state machine
module onehot(
    input w,
    input clk,
    input reset,
    output z,
    output [4:0]state
);

    wire [4:0]next;
    
    //Set up D flip flops
    dff Aflop(
        .Default(1'b1),
        .D(next[0]),
        .reset(reset),
        .clk(clk),
        .Q(state[0])
    );
    
    dff Bflop(
        .Default(1'b0),
        .D(next[1]),
        .reset(reset),
        .clk(clk),
        .Q(state[1])
    );
    
    dff Cflip(
        .Default(1'b0),
        .D(next[2]),
        .reset(reset),
        .clk(clk),
        .Q(state[2])
    );
    
    dff Dflip(
        .Default(1'b0),
        .D(next[3]),
        .reset(reset),
        .clk(clk),
        .Q(state[3])
    );
    
    dff Eflip(
        .Default(1'b0),
        .D(next[4]),
        .reset(reset),
        .clk(clk),
        .Q(state[4])
    );
    
    //State Machine Logic
    assign z = state[2] | state[4];
    assign next[0] = 1'b0;
    assign next[1] = ~w & (state[0] | state[3] | state[4]);
    assign next[2] = ~w & (state[1] | state[2]);
    assign next[3] = w & (state[0] | state[1] | state[2]);
    assign next[4] = w & (state[3] | state[4]);
    
endmodule
