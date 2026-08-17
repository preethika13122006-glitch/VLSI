module halfadder_tb;
wire s,c;
reg a,b;
halfadd dut(s,c,a,b);
initial
begin
a=1'b0;b=1'b0;
#10a=1'b0;b=1'b1;
#10a=1'b1;b=1'b0;
#10a=1'b1;b=1'b1;
end
initial
$monitor("a=%b,b=%b,s=%b,c=%b",a,b,s,c);
endmodule

