module sa(rst,clk,start,done,a,b,s);
input rst,clk,start;
input [3:0]a,b;
reg [3:0]a_reg,b_reg;
output reg done;
output reg s;
reg c;
reg [2:0]count;
always @(posedge clk)
begin
if(rst)
begin
a_reg <=4'b0000;
b_reg <=4'b0000;
s <= 1'b0;
done <= 1'b0;
c <= 1'b0;
count <= 0;
end
else if(start)
begin
a_reg <= a;
b_reg <= b;
c <= 0;
done <= 0;
count <= 0;
end
else if(!done)
begin
{c,s} <= a_reg[0]+b_reg[0]+c;
a_reg <= {1'b0,a_reg[3:1]};
b_reg <= {1'b0,b_reg[3:1]};
count <= count+1;
if(count==3)
done <= 1;
end 
end
endmodule
