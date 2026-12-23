module uart_receiver_tb;

    reg clk = 0;
    reg rst = 1;
    reg rx = 1;
    reg rdy_clr = 0;
    reg clk_en = 0;

    wire rdy;
    wire [7:0] data_out;
    wire parity_error;

    reg [7:0] test_byte = 8'hA5;
    integer i;
    integer j;

    uart_receiver #(
        .parity_type(1'b0)  
    ) uut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .rdy_clr(rdy_clr),
        .clk_en(clk_en),
        .rdy(rdy),
        .data_out(data_out),
        .parity_error(parity_error)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("receiver.vcd");
        $dumpvars(0, uart_receiver_tb);

        repeat (2) @(negedge clk);
        rst = 0;

        for (i = 0; i < 11; i = i + 1) begin

            if (i == 0)
                rx = 1'b0;                    
            else if (i <= 8)
                rx = (test_byte >> (i - 1)) & 1'b1;
            else if (i == 9)
                rx = ^test_byte;              
            else
                rx = 1'b1;                    

            for (j = 0; j < 16; j = j + 1) begin
                @(negedge clk);
                clk_en = 1'b1;
                @(negedge clk);
                clk_en = 1'b0;
            end
        end

        #1;
        $display("data_out=%h, rdy=%b, parity_error=%b",
                 data_out, rdy, parity_error);

        if (data_out === 8'hA5 && rdy === 1'b1 &&
            parity_error === 1'b0)
            $display("PASS");
        else
            $display("FAIL: expected data_out=A5, rdy=1, parity_error=0");

        #20;
        $finish;
    end

endmodule
