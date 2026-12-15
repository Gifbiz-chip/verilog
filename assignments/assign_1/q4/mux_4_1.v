module mux_2_1(
input s,i0,i1,
output y 
);
assign y=(~s&i0) | (s&i1) ;
endmodule
module mux_4_1(
input [3:0]i,
input [1:0]s,
output y
);
wire y0,y1;
mux_2_1 m1(.i0(i[0]),.i1(i[1]),.s(s[0]),.y(y0));
mux_2_1 m2(.i0(i[2]),.i1(i[3]),.s(s[0]),.y(y1));
mux_2_1 m3(.i0(y0),.i1(y1),.s(s[1]),.y(y));
endmodule
