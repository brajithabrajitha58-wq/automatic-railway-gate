// railway_gate_controller.v
// Automatic Railway Gate Controller
//
// Inputs:
//   clk          - System clock
//   reset        - Active-high reset
//   train_sensor - 1 when a train is approaching/present
//   exit_sensor  - 1 when the train has completely passed
//
// Outputs:
//   gate_open    - 1 to open the gate
//   gate_close   - 1 to close the gate
//   warning      - 1 to activate warning signal

module railway_gate_controller (
    input  wire clk,
    input  wire reset,
    input  wire train_sensor,
    input  wire exit_sensor,

    output reg gate_open,
    output reg gate_close,
    output reg warning
);

    // State definitions
    localparam IDLE    = 2'b00;
    localparam CLOSING = 2'b01;
    localparam CLOSED  = 2'b10;
    localparam OPENING = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)

            IDLE: begin
                if (train_sensor)
                    next_state = CLOSING;
                else
                    next_state = IDLE;
            end

            CLOSING: begin
                // Gate reaches closed position
                next_state = CLOSED;
            end

            CLOSED: begin
                if (exit_sensor)
                    next_state = OPENING;
                else
                    next_state = CLOSED;
            end

            OPENING: begin
                // Gate reaches open position
                next_state = IDLE;
            end

            default: begin
                next_state = IDLE;
            end

        endcase
    end

    // Output logic
    always @(*) begin

        // Default outputs
        gate_open  = 1'b0;
        gate_close = 1'b0;
        warning    = 1'b0;

        case (state)

            IDLE: begin
                gate_open  = 1'b1;
                gate_close = 1'b0;
                warning    = 1'b0;
            end

            CLOSING: begin
                gate_open  = 1'b0;
                gate_close = 1'b1;
                warning    = 1'b1;
            end

            CLOSED: begin
                gate_open  = 1'b0;
                gate_close = 1'b0;
                warning    = 1'b1;
            end

            OPENING: begin
                gate_open  = 1'b1;
                gate_close = 1'b0;
                warning    = 1'b1;
            end

            default: begin
                gate_open  = 1'b0;
                gate_close = 1'b0;
                warning    = 1'b0;
            end

        endcase
    end

endmodule
