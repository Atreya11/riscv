`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2025 02:28:26 PM
// Design Name: 
// Module Name: programcounter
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


module programcounter(
    input wire clk,
    input wire reset,
    output reg [31:0] pc,
    output  [31:0] pcnx
    );
   assign pcnx =pc +4;
   
    
    always@(posedge clk or posedge reset)
    begin
    if(reset)
    pc<=0;
    else
    pc=pcnx;
    end
endmodule
