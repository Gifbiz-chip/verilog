module traffic_light_fsm_tb;

    reg clk;
    reg rst;

    wire [2:0] roadA;
    wire [2:0] roadB;

    traffic_light_fsm #(
        .GREEN_TIME(10),
        .YELLOW_TIME(3)
    ) uut (
        .clk(clk),
        .rst(rst),
        .roadA(roadA),
        .roadB(roadB)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        $monitor("Time=%0t | State=%b | Timer=%d | Road A=%b | Road B=%b",
                  $time, uut.state, uut.timer, roadA, roadB);

        rst = 1;
        #12;
        rst = 0;

        #300;

        $finish;
    end

endmodule
