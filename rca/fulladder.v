module fulladder(a,b,cin,s,cout);
output s,cout;
input a,b,cin;
assign s=a*b*c;
assign cout=(a&b)|(b&c)|(c&a);
endmodule
