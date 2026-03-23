module half_adder(input a,b, output s,c);
assign s=a^b;
assign c=a&b;
endmodule
module full_adder_using_ha(input a,b,c_in, output s_out,c_out);
wire c0,s,c1;
half_adder ha1(.a(a),.b(b),.s(s),.c(c0));
half_adder ha2(.a(s),.b(c_in),.s(s_out),.c(c1));
assign c_out=c0|c1;
endmodule
