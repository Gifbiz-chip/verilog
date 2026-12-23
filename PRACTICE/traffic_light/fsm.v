module traffic_light #(parameter GREEN_TIME=10 , parameter YELLOW_TIME=2 )
	(
	input clk, rst ,
	output reg [2:0] roadA , roadB
	);
	parameter s0 = 2'b00;
	parameter s1 = 2'b01;
	parameter s2 = 2'b10;
	parameter s3 = 2'b11;
	parameter RED = 3'b100;
	parameter YELLOW = 3'b010;
        parameter GREEN  = 3'b001;
	
	reg [1:0] state ;
	reg [31:0] timer;
	always @(posedge clk or posedge rst)
	begin
		if (rst)begin
			state <= s0;
			timer <= 0;
		end
		else begin
			case(state)
				s0: begin 
				if(timer == GREEN_TIME -1)begin
					state <= s1;
					timer <= 0;
				end 
				else 
					timer <= timer + 1; 
			        end
				s1: begin
			        	if(timer == YELLOW_TIME -1)begin
					state <= s2;
					timer <= 0;
				end
				else
					timer <= timer+1;
			        end
				s2 : begin
					if(timer == GREEN_TIME-1)
					begin
						state <= s3;
						timer <= 0;
					end
					else 
						timer <= timer+1;
				end
				s3: begin
					if(timer == YELLOW_TIME -1)
					begin
						state <= s0;
						timer <= 0;
					end
					else
						timer <= timer +1;
				end
				default : begin
					state <= s0;
					timer <= 0;
				end
			endcase
		end
		always @(*)
		begin
			case(state)
				s0: begin
					roadA = GREEN ;
					roadB = RED;
				end
				s1 : begin
					roadA = YELLOW;
					roadB = RED ;
				end
				s2 : begin
					roadA = RED;
					roadB = GREEN ;
				end
				s3 : begin
					roadA = RED ;
					roadB = YELLOW ;
				end 
				default : begin
					roadA = RED ;
					roadB = RED ;
				end
			endcase
		end
	endmodule









				
 				
