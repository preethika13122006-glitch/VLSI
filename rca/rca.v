module rca(a,b,cin,cout,s);
output [3:0]s;
output cout;
wire c0,c1,c2;
input cin;
input [3:0]a,b;
fulladder fa0(a[0],b[0],cin,c0,s[0]);
fulladder fa1(a[1],b[1],c0,c1,s[1]);
fulladder fa2(a[2],b[2],c1,c2,s[2]);
fulladder fa3(a[3],b[3],c2,cout,s[3]);
endmodule

module fulladder(a,b,cin,s,cout);
output s,cout;
input a,b,cin;
assign s=a^b^cin;
assign cout=(a&b)|(b&cin)|(cin&a);
endmodule
