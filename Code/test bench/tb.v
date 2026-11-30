`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2024 12:14:40 PM
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb();

reg clk;
reg rst;
localparam period=10;

TOP top (.clk(clk), .rst(rst));

initial begin 
clk = 0;
forever #(period/2) clk= ~clk;
end

initial begin

rst=1'b1;
#(period);
 rst=1'b0;
#(period*13);
$finish;
end


endmodule
