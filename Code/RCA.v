`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2024 11:12:05 AM
// Design Name: 
// Module Name: RCA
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


module RCA #(parameter N = 8) ( input[N-1:0] B, input[N-1:0] A, input cin,
    output[N-1:0] S, output cout);
   
    wire[N:0] C;
    
assign C[0] = cin;
assign cout = C[N];

genvar i;
generate
for (i=0; i<N; i=i+1) begin: mygenloop
    bin_adder FA (.a(A[i]), .b(B[i]), .ci(C[i]), .co(C[i+1]), .s(S[i]));
end
endgenerate
endmodule