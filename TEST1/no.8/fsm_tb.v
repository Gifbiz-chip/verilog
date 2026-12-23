
module fsm_111_000_tb();
    reg clk, rst, x;
    wire y;
    fsm_111_000 uut (
        .clk(clk),
        .rst(rst),
        .x(x),
        .y(y)
    );
    initial 
    clk = 1;
    always #5 clk = ~clk;
    initial begin 
        $dumpfile ("fsm.vcd");
        $dumpvars ();
    end
    initial begin
        $monitor("Time=%0t  clk=%b  rst=%b  x=%b | y=%b", $time, clk, rst, x, y);
        rst = 1;
        x = 1;
        #10 rst = 0;
        #10 x = 0;
        #10 x = 0;
        #10 x = 0;
        #10 x = 0;
        #10 x = 1;
        #10 x = 1;
        #10 x = 1;
        #10 x = 1;
        #20 $finish;
    end
endmodule
