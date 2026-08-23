module aes_final_round(
    input  [127:0] state_in,
    input  [127:0] round_key,
    output [127:0] state_out
);

wire [127:0] sb_out;
wire [127:0] sr_out;

subbytes SB(
    .state_in(state_in),
    .state_out(sb_out)
);

shiftrows SR(
    .state_in(sb_out),
    .state_out(sr_out)
);

addroundkey ARK(
    .state_in(sr_out),
    .round_key(round_key),
    .state_out(state_out)
);

endmodule
