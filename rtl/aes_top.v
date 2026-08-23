module aes_top(
    input clk,
    input rst,
    input start,

    input  [127:0] plaintext,
    input  [127:0] key,

    output [127:0] ciphertext,
    output done
);

    // ============================================================
    // ROUND KEYS
    // ============================================================

    wire [127:0] rk0;
    wire [127:0] rk1;
    wire [127:0] rk2;
    wire [127:0] rk3;
    wire [127:0] rk4;
    wire [127:0] rk5;
    wire [127:0] rk6;
    wire [127:0] rk7;
    wire [127:0] rk8;
    wire [127:0] rk9;
    wire [127:0] rk10;


    // ============================================================
    // AES STATE SIGNALS
    // ============================================================

    wire [127:0] state0;
    wire [127:0] state1;
    wire [127:0] state2;
    wire [127:0] state3;
    wire [127:0] state4;
    wire [127:0] state5;
    wire [127:0] state6;
    wire [127:0] state7;
    wire [127:0] state8;
    wire [127:0] state9;
    wire [127:0] state10;


    // ============================================================
    // AES CONTROLLER
    // ============================================================

    aes_controller CTRL(
        .clk(clk),
        .rst(rst),
        .start(start),
        .done(done)
    );


    // ============================================================
    // AES-128 KEY EXPANSION
    // ============================================================

    key_expansion KE(
        .key(key),

        .rk0(rk0),
        .rk1(rk1),
        .rk2(rk2),
        .rk3(rk3),
        .rk4(rk4),
        .rk5(rk5),
        .rk6(rk6),
        .rk7(rk7),
        .rk8(rk8),
        .rk9(rk9),
        .rk10(rk10)
    );


    // ============================================================
    // INITIAL ADDROUNDKEY
    //
    // State = Plaintext XOR Key
    // ============================================================

    addroundkey ARK0(
        .state_in(plaintext),
        .round_key(rk0),
        .state_out(state0)
    );


    // ============================================================
    // AES ROUND 1
    //
    // SubBytes
    // ShiftRows
    // MixColumns
    // AddRoundKey
    // ============================================================

    aes_round R1(
        .state_in(state0),
        .round_key(rk1),
        .state_out(state1)
    );


    // ============================================================
    // AES ROUND 2
    // ============================================================

    aes_round R2(
        .state_in(state1),
        .round_key(rk2),
        .state_out(state2)
    );


    // ============================================================
    // AES ROUND 3
    // ============================================================

    aes_round R3(
        .state_in(state2),
        .round_key(rk3),
        .state_out(state3)
    );


    // ============================================================
    // AES ROUND 4
    // ============================================================

    aes_round R4(
        .state_in(state3),
        .round_key(rk4),
        .state_out(state4)
    );


    // ============================================================
    // AES ROUND 5
    // ============================================================

    aes_round R5(
        .state_in(state4),
        .round_key(rk5),
        .state_out(state5)
    );


    // ============================================================
    // AES ROUND 6
    // ============================================================

    aes_round R6(
        .state_in(state5),
        .round_key(rk6),
        .state_out(state6)
    );


    // ============================================================
    // AES ROUND 7
    // ============================================================

    aes_round R7(
        .state_in(state6),
        .round_key(rk7),
        .state_out(state7)
    );


    // ============================================================
    // AES ROUND 8
    // ============================================================

    aes_round R8(
        .state_in(state7),
        .round_key(rk8),
        .state_out(state8)
    );


    // ============================================================
    // AES ROUND 9
    // ============================================================

    aes_round R9(
        .state_in(state8),
        .round_key(rk9),
        .state_out(state9)
    );


    // ============================================================
    // AES FINAL ROUND 10
    //
    // IMPORTANT:
    // AES Round 10 DOES NOT contain MixColumns.
    //
    // SubBytes
    // ShiftRows
    // AddRoundKey
    // ============================================================

    aes_final_round R10(
        .state_in(state9),
        .round_key(rk10),
        .state_out(state10)
    );


    // ============================================================
    // FINAL CIPHERTEXT
    // ============================================================

    assign ciphertext = state10;

endmodule
