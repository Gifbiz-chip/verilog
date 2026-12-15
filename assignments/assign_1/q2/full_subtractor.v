module half_subtractor(
input a,b,
output D,B
);
assign D= a^b;
assign B= ~a&b;
endmodule
module full_subtractor(
input a,b,c,
output D,Bo
);
wire d1,b1,b2;
half_subtractor HS1(.a(a),.b(b),.D(d1),.B(b1));
half_subtractor HS2(.a(d1),.b(c),.D(D),.B(b2));
assign Bo= b1|b2;
endmodule

