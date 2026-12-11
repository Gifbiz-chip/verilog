module transmitter(
input clk,
input wr_en,
input rst,
input enb,
input  [7:0] data_in,
output reg tx,
output busy
);

parameter parity_type = 1'b0;
parameter idle_state =3'b000;
parameter start_state =3'b001;
parameter data_state =3'b010;
parameter parity_state = 3'b011;
parameter stop_state =3'b100;

reg [7:0] data ;
reg [2:0] index ;
reg [2:0] state ;
reg parity_bit ;

always @(posedge clk) begin
	if(rst) begin
		tx <= 1'b1;
		state <= idle_state;
		index <= 3'b0;
		data <= 8'b0;
		parity_bit <= 1'b0;
	end
	else begin
		case (state)
			idle_state : begin
				tx <= 1;
				if(wr_en)begin
					tx <= 1'b0;
					state <= start_state;
					data <= data_in ;
					index<= 3'b0;
					parity_bit <= parity_type ? ~(^data_in): (^data_in) ;
				end 
			end
			start_state : begin
				if(enb)begin
					tx <= 1'b0;
					state <= data_state ;
				end
			end
			data_state : begin
				if(enb) begin
					tx <= data[index];
					if(index == 3'h7)
						state <= parity_state ;
					else 
						index <= index + 3'h1;
				end
			end
			parity_state : begin
				if(enb) begin
					tx <= parity_bit ;
					state <= stop_state ;
				end
			end
			stop_state : begin
				if(enb) begin
					tx <=1'b1;
					state <= idle_state;
				end
			end
			default : begin
				tx <= 1'b1;
				state <= idle_state;
			end
		endcase
	end
end

assign busy = (state != idle_state);
endmodule

