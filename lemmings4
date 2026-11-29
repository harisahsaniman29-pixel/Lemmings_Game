module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging
);

    // 7 states: Add SPLAT (dead/terminal state)
    parameter [2:0] LEFT       = 3'd0,
                    RIGHT      = 3'd1,
                    FALL_LEFT  = 3'd2,
                    FALL_RIGHT = 3'd3,
                    DIG_LEFT   = 3'd4,
                    DIG_RIGHT  = 3'd5,
                    SPLAT      = 3'd6;

    reg [2:0] state, next_state;
    reg [4:0] fall_cnt; // 5-bit counter to track >20 falling cycles (saturates at 20+)

    // 1. Sequential state register + datapath fall counter
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state    <= LEFT;
            fall_cnt <= 5'd0;
        end
        else begin
            state <= next_state;
            
            // Counter logic: increment only while falling, reset otherwise
            if (state == FALL_LEFT || state == FALL_RIGHT) begin
                if (fall_cnt < 5'd20) // Saturate at 20 to prevent 5-bit rollover!
                    fall_cnt <= fall_cnt + 5'd1;
            end
            else begin
                fall_cnt <= 5'd0;
            end
        end
    end

    // 2. Combinational next-state logic
    always @(*) begin
        case (state)
            LEFT: begin
                if (!ground)          next_state = FALL_LEFT;
                else if (dig)         next_state = DIG_LEFT;
                else if (bump_left)   next_state = RIGHT;
                else                  next_state = LEFT;
            end

            RIGHT: begin
                if (!ground)          next_state = FALL_RIGHT;
                else if (dig)         next_state = DIG_RIGHT;
                else if (bump_right)  next_state = LEFT;
                else                  next_state = RIGHT;
            end

            FALL_LEFT: begin
                if (ground) begin
                    if (fall_cnt >= 5'd20) next_state = SPLAT; // Fell > 20 cycles
                    else                   next_state = LEFT;
                end
                else begin
                    next_state = FALL_LEFT;
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    if (fall_cnt >= 5'd20) next_state = SPLAT; // Fell > 20 cycles
                    else                   next_state = RIGHT;
                end
                else begin
                    next_state = FALL_RIGHT;
                end
            end

            DIG_LEFT: begin
                if (!ground)          next_state = FALL_LEFT;
                else                  next_state = DIG_LEFT;
            end

            DIG_RIGHT: begin
                if (!ground)          next_state = FALL_RIGHT;
                else                  next_state = DIG_RIGHT;
            end

            SPLAT: begin
                next_state = SPLAT; // Terminal state: stays here until areset
            end

            default: next_state = LEFT;
        endcase
    end

    // 3. Combinational Moore outputs (in SPLAT, all outputs are 0)
    assign walk_left  = (state == LEFT);
    assign walk_right = (state == RIGHT);
    assign aaah       = (state == FALL_LEFT) || (state == FALL_RIGHT);
    assign digging    = (state == DIG_LEFT)  || (state == DIG_RIGHT);

endmodule
