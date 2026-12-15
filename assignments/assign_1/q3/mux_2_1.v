module mux_2_1(
input s,i1,i2,
output y
);
wire a,b,c;
not(a,s);
and(b,a,i1);
and(c,s,i2);
or(y,b,c);
endmodule
