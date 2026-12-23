module fsm_111_000 (
    input clk, rst, x, 
    output y
);
  parameter S0 = 3'd0, A1 = 3'd1, A2 = 3'd2, A3 = 3'd3, B1 = 3'd4, B2 = 3'd5, B3 = 3'd6;
  reg [2:0] state, next;
  always @(posedge clk or posedge rst)
    if (rst) 
        state <= S0;
    else     
        state <= next;
  always @(*) begin
    case (state)
      S0: next = x ? B1 : A1;
      A1: next = x ? B1 : A2;
      A2: next = x ? B1 : A3;
      A3: next = x ? B1 : A3;   
      B1: next = x ? B2 : A1;
      B2: next = x ? B3 : A1;
      B3: next = x ? B3 : A1;  
      default: next = S0;
    endcase
  end
  assign y = (state == A3) || (state == B3);
endmodule