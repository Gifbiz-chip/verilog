module priority_encoder_tb();
    reg [7:0] D;
    wire [2:0] Y;
    wire valid;
    priority_encoder_8to3 uut (
        .D(D),
        .Y(Y),
        .valid(valid)
    );
    initial begin
        $dumpfile("encoder.vcd");
        $dumpvars();
    end
    initial begin
        $monitor("D=%b | Y=%b | valid=%b", D, Y, valid);
        D = 8'b00000000; #10;
        D = 8'b00000001; #10;
        D = 8'b00000010; #10;
        D = 8'b00000100; #10;
        D = 8'b00001000; #10;
        D = 8'b00010000; #10;
        D = 8'b00100000; #10;
        D = 8'b01000000; #10;
        D = 8'b10000000; #10;
        D = 8'b10001001; #10;
        D = 8'b01110000; #10;
        D = 8'b11111111; #10;
        $finish;
    end
endmodule