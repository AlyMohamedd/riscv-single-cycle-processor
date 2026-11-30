`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2024 11:13:07 AM
// Design Name: 
// Module Name: ALU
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


module ALU #(parameter N=32)(input [3:0] sel, input [N-1:0] a, input [N-1:0] b, output reg [N-1:0] Y, output reg zeroflag);
wire [N-1:0] mux2_out;
wire[N-1:0] sum;
wire[N-1:0] AND;
wire[N-1:0] OR;


mux  #(.N(N)) mux2x1 (.sel(sel[2]), .a(b), .b(~b), .Y( mux2_out));
RCA #(.N(N)) adder(.B(mux2_out), .A(a), .cin(sel[2]), .S(sum));

assign AND = a&b;
assign OR = a|b;

                                     
always @(*)                           
   begin                             
       case(sel)                     
           4'b0010: Y = sum; 
           4'b0110: Y = sum; 
           4'b0000: Y = AND; 
           4'b0001: Y = OR; 
           default: Y = 0;  
       endcase                       
                                     
       if(Y==0) zeroflag = 1;       
                                     
      else zeroflag = 0;            
   end                               
                                     
                                     
endmodule
