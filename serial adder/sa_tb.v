`timescale 1ns/1ps
module sa_tb;
reg clk,rst,start;
reg [3:0]a,b;
wire s;
wire done;
sa dut(rst,clk,start,done,a,b,s);
initial begin
clk=0;
forever #5 clk =~clk;
end
initial begin
rst=1;
start=0;
a=0;
b=0;
#20
rst=0;
@(posedge clk);
a=4'b0101;
b=4'b0011;
start=1;
@(posedge clk);
start=0;
wait(done);
#20;
@(posedge clk);
a=4'b1001;
b=4'b0110;
start=1;
wait(done);
#20;
rst=1;
#15;
rst=0;
$finish;
end
initial begin
$monitor("clk=%b,rst=%b,start=%b,a=%b,b=%b,s=%b,done=%b",clk,rst,start,a,b,s,done);
end
endmodule


