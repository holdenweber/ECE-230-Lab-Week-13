// Implement binary state machine
module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0]state
);

    wire[2:0] next;
    
    dff zero(
        .Default(0'b0),
        .D(next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );
    
    dff one(
        .Default(0'b0),
        .D(next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );
    
    dff two(
        .Default(0'b0),
        .D(next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );
    
    assign z = ~state[0] & state[1] & ~state[2] | ~state[0] & ~state[1] & state[2];
    assign next[2] = w & state[2] | w & state[1] & state[0];
    assign next[1] = w & ~state[2] & ~state[1] | state[1] ^ state[0];
    assign next[0] = ~w & ~state[1] & ~state[0] | ~w & state[1] & state[0] | w & ~state[2] & ~state[1] | w & ~state[2] & ~state[0];

endmodule