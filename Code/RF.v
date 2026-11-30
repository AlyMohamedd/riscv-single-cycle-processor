`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2024 11:15:25 AM
// Design Name: 
// Module Name: RF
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


module RF #(parameter N=32)(input [4:0] read_1, 
input [4:0] read_2, 
input clk, input reset, 
input [4:0] write_S,  
output [N-1:0] read_reg1, 
output [N-1:0] read_reg2, 
input [N-1:0] write_1, input regwrite);

reg [N-1:0] register_file[N-1:0];

assign read_reg1 = register_file[read_1];
assign read_reg2 = register_file[read_2];



integer z;
always @(posedge clk,posedge reset)
    begin
       if (reset==1) begin
       for(z=0;z<N;z=z+1) begin
           register_file[z]<=0;
       end
       end
       else begin
       
       if(regwrite && write_S!=0)begin
       register_file[write_S]<=write_1;
       end
       end
    end
endmodule

