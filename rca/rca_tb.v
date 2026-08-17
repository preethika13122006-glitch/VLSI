`timescale 1ns/1ps
module rca_tb;
wire [3:0]s;
wire cout;
reg [3:0]a,b;
reg cin;
rca dut(a,b,cin,cout,s);
initial
begin
a=4'b0000;b=4'b0000;cin=1'b0;
#10 a=4'b0110;b=4'b0001;
#10 a=4'b1001;b=4'b1000;
#10 a=4'b0101;b=4'b0011;

#10 $finish;
end
initial
$monitor("a=%b,b=%b,cin=%b,s=%b,cout=%b",a,b,cin,s,cout);
endmodule

