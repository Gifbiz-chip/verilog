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
	forever #10 clk =~clk ;
end
initial begin
	rst = 1;
	wr_en =0;
	data_in = 8'h00;
	rdy_clr = 0;

	#100;
	rst = 0;

	#100;
	data_in = 8'hA5;
	wr_en = 1;

	#20;
	wr_en = 0;

	wait(rdy == 1);
	$dispaly ("Sent data = %h" , 8'hA5 );
	$display ("Received data = %h" , data_out ) ;
	$dispaly ("Parity error = %b" , parity_error );

	#20;
	rdy_clr = 1;
	#20;
	rdy_clr = 0;

	wait (busy == 0);

	#100;
	data_in = 8'h3C;
	wr_en =1;

	#20;
	wr_en = 0;

	wait(rdy == 1);
	$display ("Sent data = %h" , 8'h3C );
	$display ("Received data = %h" , data_out );
	$display ("Parity error = %b" , parity_error);

	#20;
	rdy_clr = 1;


	#20;
	rdy_clr = 0;

	#100;
	$finish;
end
endmodule
	
