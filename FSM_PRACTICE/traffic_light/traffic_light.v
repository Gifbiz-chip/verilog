module traffic_light_fsm #(
    parameter GREEN_TIME  = 10,            // initialized parameter 
    parameter YELLOW_TIME = 3
)
(
    input clk,
    input rst,

    output reg [2:0] roadA,               // input and output signals 
    output reg [2:0] roadB
);
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;                 // four different states 
    parameter S3 = 2'b11;

    parameter RED    = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b001;           // fixed values for colour 

    reg [1:0] state;
    reg [31:0] timer;                    // state transition variables

    
    always @(posedge clk or posedge rst) begin

        if (rst) begin
            state <= S0;
            timer <= 0;
        end

        else begin

            case (state)

                S0: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S1;
                        timer <= 0;                      // ROAD A_green
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end

                S1: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S2;
                        timer <= 0;                     // ROAD A_yellow
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end

                S2: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S3;
                        timer <= 0;                   // ROAD B_green
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end

                S3: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S0;
                        timer <= 0;                  // ROAD B_yellow
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end

                default: begin
                    state <= S0;
                    timer <= 0;
                end

            endcase
        end
    end

    always @(*) begin

        case (state)

            S0: begin
                roadA = GREEN;
                roadB = RED;
            end

            S1: begin
                roadA = YELLOW;
                roadB = RED;
            end

            S2: begin
                roadA = RED;
                roadB = GREEN;
            end

            S3: begin
                roadA = RED;
                roadB = YELLOW;
            end

            default: begin
                roadA = RED;
                roadB = RED;
            end

        endcase
    end

endmodule
