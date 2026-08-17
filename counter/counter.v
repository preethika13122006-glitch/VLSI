module counter(q,rst,clk);
output [7:0]q;
reg [7:0]q;
input rst,clk;
always @(posedge clk)
begin
if (rst)
q <=8'b00000000;
else
q<=q+1'b1;
end
endmodule

