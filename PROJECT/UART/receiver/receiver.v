module uart_receiver #(
    parameter parity_type = 1'b0  
)(
    input clk,
    input rst,
    input rx,
    input rdy_clr,
    input clk_en,                 
    output reg rdy,
    output reg [7:0] data_out,
    output reg parity_error
);

    parameter start_state  = 2'b00;
    parameter data_state   = 2'b01;
    parameter parity_state = 2'b10;
    parameter stop_state   = 2'b11;

    reg [1:0] state;
    reg [3:0] sample_count;
    reg [2:0] index;
    reg [7:0] temp_register;

    always @(posedge clk) begin
        if (rst) begin
            rdy           <= 1'b0;
            data_out      <= 8'b0;
            parity_error  <= 1'b0;
            state         <= start_state;
            sample_count  <= 4'b0;
            index         <= 3'b0;
            temp_register <= 8'b0;
        end else begin
            if (rdy_clr)
                rdy <= 1'b0;

            if (clk_en) begin
                case (state)

                    start_state: begin
                        if (rx == 1'b0) begin
                            if (sample_count == 4'd7) begin
                                state         <= data_state;
                                sample_count  <= 4'b0;
                                index         <= 3'b0;
                                temp_register <= 8'b0;
                                parity_error  <= 1'b0;
                            end else begin
                                sample_count <= sample_count + 1'b1;
                            end
                        end else begin
                            sample_count <= 4'b0;
                        end
                    end

                    data_state: begin
                        if (sample_count == 4'd15) begin
                            temp_register[index] <= rx;
                            sample_count <= 4'b0;

                            if (index == 3'd7) begin
                                index <= 3'b0;
                                state <= parity_state;
                            end else begin
                                index <= index + 1'b1;
                            end
                        end else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                  
                    parity_state: begin
                        if (sample_count == 4'd15) begin
                            if (parity_type == 1'b0)
                                parity_error <= (rx != (^temp_register));
                            else
                                parity_error <= (rx != ~(^temp_register));

                            sample_count <= 4'b0;
                            state <= stop_state;
                        end else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                    stop_state: begin
                        if (sample_count == 4'd15) begin
                            data_out <= temp_register;
                            rdy <= 1'b1;
                            sample_count <= 4'b0;
                            state <= start_state;
                        end else begin
                            sample_count <= sample_count + 1'b1;
                        end
                    end

                    default: begin
                        state <= start_state;
                        sample_count <= 4'b0;
                    end

                endcase
            end
        end
    end

endmodule
