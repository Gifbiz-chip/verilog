module fadd_tb();
    reg [7:0] a8, b8;
    reg cin8;
    wire [7:0] sum8;
    wire cout8;         // for 8
    reg [15:0] a16, b16;
    reg cin16;
    wire [15:0] sum16;
    wire cout16;        // for 16
    fadd #(8) FA8 (
        .a(a8),
        .b(b8),
        .cin(cin8),
        .sum(sum8),
        .cout(cout8)    // for 8
    );
    fadd #(16) FA16 (
        .a(a16),
        .b(b16),
        .cin(cin16),
        .sum(sum16),
        .cout(cout16)    // for 16
    );
    initial begin
        $dumpfile("fadd.vcd");
        $dumpvars();
    end
    initial begin
        a8 = 8'd10; b8 = 8'd20; cin8 = 0;
        a16 = 16'd100; b16 = 16'd200; cin16 = 0;
        #10;
        $strobe("8-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a8, b8, cin8, sum8, cout8);
        $strobe("16-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a16, b16, cin16, sum16, cout16);
        a8 = 8'd255; b8 = 8'd1; cin8 = 0;
        a16 = 16'd65535; b16 = 16'd1; cin16 = 0;
        #10;
        $strobe("8-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a8, b8, cin8, sum8, cout8);
        $strobe("16-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a16, b16, cin16, sum16, cout16);
        a8 = 8'd50; b8 = 8'd75; cin8 = 1;
        a16 = 16'd1000; b16 = 16'd2000; cin16 = 1;
        #10;
        $strobe("8-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a8, b8, cin8, sum8, cout8);
        $strobe("16-bit: A=%d B=%d Cin=%b | Sum=%d Cout=%b", a16, b16, cin16, sum16, cout16);
        #10;
        $finish;
    end
endmodule