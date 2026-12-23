module priority_encoder_8to3 (
  input [7:0] D,
  output reg [2:0] Y,
  output reg valid
);
  always @(*) begin
    valid = 1'b1;
    casez (D)
      8'b00000001: Y = 3'd0;
      8'b0000001z: Y = 3'd1;
      8'b000001??: Y = 3'd2;
      8'b00001zzz: Y = 3'd3;
      8'b0001????: Y = 3'd4;
      8'b001?????: Y = 3'd5;
      8'b01zzzzzz: Y = 3'd6;
      8'b1???????: Y = 3'd7;
      default: begin Y = 3'd0; valid = 1'b0; 
      end
    endcase
  end
endmodule