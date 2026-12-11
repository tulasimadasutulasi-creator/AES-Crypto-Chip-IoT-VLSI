`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:28:35 01/07/2022
// Design Name:   top
// Module Name:   C:/Users/YMTS0352/Desktop/CODE/tb_top.v
// Project Name:  CODE
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: top
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module tb_top;

	// Inputs
	reg clk;
	reg rst;
	reg enable;
	reg [255:0] keyin;
	reg [127:0] plaintext;

	// Outputs
	wire [127:0] FINAL_out;

	// Instantiate the Unit Under Test (UUT)
	top uut (
		.clk(clk), 
		.rst(rst), 
		.enable(enable), 
		.keyin(keyin), 
		.plaintext(plaintext), 
		.FINAL_out(FINAL_out)
	);
always #5 clk = ~clk;

	initial begin
		// Initialize Inputs
		clk = 0;
		rst = 1;
		enable = 0;
		keyin = 256'h5698741028714596240125487625012654938296544013254698298774210212;
		plaintext = 128'hcfdebcfdaedbbcfcadfefdebbcfadded;

		#100;
        
		rst = 0;
		enable = 1;
	end
      
endmodule

