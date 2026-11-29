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

    // 6 states: Walk, Fall, and Dig for both Left and Right directions
    parameter [2:0] LEFT       = 3'd0,
                    RIGHT      = 3'd1,
                    FALL_LEFT  = 3'd2,
                    FALL_RIGHT = 3'd3,
                    DIG_LEFT   = 3'd4,
                    DIG_RIGHT  = 3'd5;

    reg [2:0] state, next_state;

    // 1. Sequential state register with asynchronous reset
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= LEFT;
        else
            state <= next_state;
    end

    // 2. Combinational next-state logic (with strict priority order)
    always @(*) begin
        case (state)
            LEFT: begin
                if (!ground)          next_state = FALL_LEFT;  // Priority 1: Fall
                else if (dig)         next_state = DIG_LEFT;   // Priority 2: Dig
                else if (bump_left)   next_state = RIGHT;      // Priority 3: Switch direction
                else                  next_state = LEFT;
            end

            RIGHT: begin
                if (!ground)          next_state = FALL_RIGHT; // Priority 1: Fall
                else if (dig)         next_state = DIG_RIGHT;  // Priority 2: Dig
                else if (bump_right)  next_state = LEFT;       // Priority 3: Switch direction
                else                  next_state = RIGHT;
            end

            FALL_LEFT: begin
                if (ground)           next_state = LEFT;       // Resume original direction
                else                  next_state = FALL_LEFT;
            end

            FALL_RIGHT: begin
                if (ground)           next_state = RIGHT;      // Resume original direction
                else                  next_state = FALL_RIGHT;
            end

            DIG_LEFT: begin
                if (!ground)          next_state = FALL_LEFT;  // Broke through ground -> fall
                else                  next_state = DIG_LEFT;   // Keep digging (ignore bumps)
            end

            DIG_RIGHT: begin
                if (!ground)          next_state = FALL_RIGHT; // Broke through ground -> fall
                else                  next_state = DIG_RIGHT;  // Keep digging (ignore bumps)
            end

            default: next_state = LEFT;
        endcase
    end

    // 3. Combinational Moore outputs
    assign walk_left  = (state == LEFT);
    assign walk_right = (state == RIGHT);
    assign aaah       = (state == FALL_LEFT) || (state == FALL_RIGHT);
    assign digging    = (state == DIG_LEFT)  || (state == DIG_RIGHT);

endmodule
