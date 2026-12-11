module transmitter_tb();
reg clk;
reg wr_en;
reg rst;
reg enb;
reg [7:0] data_in;
wire tx;
wire busy;

transmitter dut(
	.clk(clk),
	.wr_en(wr_en),
	.rst(rst),
	.enb(enb),
	.data_in(data_in),
	.tx(tx),
	.busy(busy)
);

always #5 clk=~clk;

initial begin
	$dumpfile("transmitter.vcd");
	$dumpvars(0, transmitter_tb);

	clk=0;
	wr_en=0;
	rst=1;
	enb=0;
	data_in =8'b10101101;

	#20;
	rst=0;

	#10;
	wr_en=1;
	#10;
	wr_en=0;

	repeat(11) begin
		#40 enb =1;
		#10 enb =0;
	end

	#20;
	$finish;
	end
	endmodule

