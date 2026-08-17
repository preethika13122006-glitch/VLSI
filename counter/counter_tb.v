`timescale 1ns/1ps
module counter_tb;
wire [7:0]q;
reg rst,clk;
counter dut (q,rst,clk);
initial
begin
clk=1'b0;rst=1'b1;
# 100 rst=1'b0;
#2000 $finish;
end
always #50 clk=~clk;
initial 
$monitor("q=%b,rst=%b,clk=%b",q,rst,clk);
endmodule
