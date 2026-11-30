`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2024 11:21:09 AM
// Design Name: 
// Module Name: TOP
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


module TOP(input clk, rst, output reg [15:0] led, input [1:0] ledSel, input [3:0] ssdSel
, input ssdclk, output [3:0] Anode, output [6:0] LED_out);

wire [31:0] data_out;
wire [31:0] pc_out;
wire[31:0] read_reg1;
wire[31:0] read_reg2;
wire branch, memread, memtoreg, memwrite, alusrc, regwrite;
wire [1:0] aluop;
wire [31:0] imm;
wire [3:0] aluctout;
wire [31:0] mux_out;
wire [31:0] aluout;
wire zeroflag;
wire [31:0] datamemout;
wire [31:0] writedata;
wire [31:0] shifted;
wire [31:0] baddout;
wire [31:0] baddout1;
wire [31:0] mux_out5;
reg [12:0] ssd;


PC  #(.N(32)) pc (clk, rst, pc_out, mux_out5 , 1'b1);
instmem ins_mem (pc_out[7:2], data_out);
RF  #(.N(32))rf (data_out[19:15], data_out[24:20],clk, rst, data_out[11:7], read_reg1, read_reg2, writedata, regwrite);
CTRL ctrl (data_out[6:2], branch, memread, memtoreg, memwrite, alusrc, regwrite, aluop);
ImmGen immgen(imm, data_out);
 ALU_CTRL aluctrl(aluop, aluctout, data_out[14:12], data_out[30]);
mux #(.N(32)) muX (alusrc, read_reg2, imm, mux_out);
 ALU #(.N(32)) alu (aluctout, read_reg1, mux_out, aluout, zeroflag);
 datamem data_mem (clk, memread, memwrite, aluout [7:2], read_reg2, datamemout);
mux #(.N(32)) muX1 (memtoreg, aluout, datamemout, writedata);
shift_left #(.N(32)) shft (imm, shifted);
 RCA #(.N(32)) rca (pc_out, shifted, 1'b0, baddout);
  RCA #(.N(32)) rca2 (pc_out, 32'd4, 1'b0, baddout1);
mux #(.N(32)) muX2 (zeroflag&branch, baddout1, baddout, mux_out5);



Four_Digit_Seven_Segment_Driver_Optimized ssdopt (ssdclk,ssd, Anode,LED_out);

always @(*)
    begin
        case(ledSel)
            2'b00: led = data_out[15:0]; // "0"
            2'b01: led = data_out[31:16]; // "1"
            2'b10: led = {2'b0, aluctout, zeroflag, zeroflag&branch, branch, memread, memtoreg, aluop, memwrite, alusrc, regwrite}; // "2"
            default: led = data_out[15:0];
        endcase
    end

always @(*)
    begin
        case(ssdSel)
            4'b0000: ssd = pc_out[12:0]; // "0"
            4'b0001: ssd = baddout1[12:0]; // "0"
            4'b0010: ssd = baddout[12:0]; // "0"
            4'b0011: ssd = mux_out5[12:0]; // "0"
            4'b0100: ssd = read_reg1[12:0]; // "0"
            4'b0101: ssd = read_reg2[12:0]; // "0"
            4'b0110: ssd = writedata[12:0]; // "0"
            4'b0111: ssd = imm[12:0]; // "0"
            4'b1000: ssd = shifted[12:0]; // "0"
            4'b1001: ssd = mux_out[12:0]; // "0"
            4'b1010: ssd = aluout[12:0]; // "0"
            4'b1011: ssd = datamemout[12:0]; // "0"
            default: ssd =  pc_out[12:0];
        endcase
    end

endmodule
