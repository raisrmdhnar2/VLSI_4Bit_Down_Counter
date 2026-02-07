`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/26/2025 08:42:54 PM
// Design Name: 
// Module Name: cnt_down4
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


module cnt_down4(
    input clk,
    input rst,
    input enable,
    output [3:0] q
    );
    
    reg [3:0] q_ps;   // present state
    reg [3:0] q_ns;   // next state
    //  STATE REGISTER (DFF)
    always @(posedge clk) begin
        if (rst)
            q_ps <= 4'b1111;     // reset ke 15
        else
            q_ps <= q_ns;        // update next state
    end
    
    //  NEXT STATE LOGIC
    wire d0 = (enable & ~q_ps[0]) | (~enable & q_ps[0]);

    wire t1 = enable & ~q_ps[0];
    wire t2 = enable & ~q_ps[0] & ~q_ps[1];
    wire t3 = enable & ~q_ps[0] & ~q_ps[1] & ~q_ps[2];

    wire d1 = q_ps[1] ^ t1;
    wire d2 = q_ps[2] ^ t2;
    wire d3 = q_ps[3] ^ t3;

    always @(*) begin
        q_ns[0] = d0;
        q_ns[1] = d1;
        q_ns[2] = d2;
        q_ns[3] = d3;
    end

    //  OUTPUT LOGIC
    assign q = q_ps;

endmodule
