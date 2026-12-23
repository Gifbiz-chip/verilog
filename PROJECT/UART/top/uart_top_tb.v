module uart_top_tb();
reg clk;
reg rst;
reg wr_en;
reg [7:0] data_in;
reg rdy_clr;
wire tx;
wire busy;
wire rdy;
wire [7:0] data_out;
wire parity_error;

uart_top #(.PARITY_TYPE(1'b0)) dut(
	.clk(clk),
	.rst(rst),
	.wr_en(wr_en),
	.data_in(data_in),
	.tx(tx),
	.busy(busy),
	.rx(tx),
	.rdy_clr(rdy_clr),
	.rdy(rdy),
	.data_out(data_out),
	.parity_error(parity_error)
);

initial begin
	clk=0;
	forever #5 clk =~clk ;
end
initial begin 
	$dumpfile("uart_top.vcd");
	$dumpvars();
end
initial begin
	rst = 1;
	wr_en =0;
	data_in = 8'h00;
	rdy_clr = 0;

	#50;
	rst = 0;

	#50;
	data_in = 8'hA5;
	wr_en = 1;

	#10;
	wr_en = 0;

	wait(rdy == 1);
	$display ("Sent data = %b" , 8'hA5 );
	$display ("Received data = %b" , data_out ) ;
	$display ("Parity error = %b" , parity_error );

	#10;
	rdy_clr = 1;
	#10;
	rdy_clr = 0;

	wait (busy == 0);

	#50;
	data_in = 8'h3C;
	wr_en =1;

	#10;
	wr_en = 0;

	wait(rdy == 1);
	$display ("Sent data = %b" , 8'h3C );
	$display ("Received data = %b" , data_out );
	$display ("Parity error = %b" , parity_error);

	#10;
	rdy_clr = 1;


	#10;
	rdy_clr = 0;

	#50;
	$finish;
end
endmodule
	
