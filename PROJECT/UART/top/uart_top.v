module uart_top #(
    parameter PARITY_TYPE = 1'b0      
)(
    input        clk,
    input        rst,
    input        wr_en,
    input  [7:0] data_in,
    output       tx,
    output       busy,
    input        rx,
    input        rdy_clr,
    output       rdy,
    output [7:0] data_out,
    output       parity_error
);
    wire tx_enb, rx_enb;

    baud_rate_generator BRG (
        .clk   (clk),
        .rst   (rst),
        .tx_enb(tx_enb),
        .rx_enb(rx_enb)
    );

    transmitter #(.parity_type(PARITY_TYPE)) TX_U (
        .clk    (clk),
        .wr_en  (wr_en),
        .rst    (rst),
        .enb    (tx_enb),
        .data_in(data_in),
        .tx     (tx),
        .busy   (busy)
    );

    uart_receiver #(.parity_type(PARITY_TYPE)) RX_U (
        .clk         (clk),
        .rst         (rst),
        .rx          (rx),
        .rdy_clr     (rdy_clr),
        .clk_en      (rx_enb),
        .rdy         (rdy),
        .data_out    (data_out),
        .parity_error(parity_error)
    );
endmodule

