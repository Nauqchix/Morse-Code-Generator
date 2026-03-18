`timescale 1ns/1ps
// Code your testbench here
// or browse Examples
module tb_top();
  //Inputs
  reg clk;
  reg rst_n;
  reg [5:0] letter_code_i;
  reg letter_space_i;
  reg word_space_i;
  reg start_i;
  
  //Outputs of reference model
  wire morse_o_ref;
  wire busy_o_ref;
  
  //Outputs of DUT
  wire morse_o_dut;
  wire busy_o_dut;
  
  reg morse_o_dut_1d;
  
  wire two_model_out_equal;
  
  reg check_enable;
  
  assign two_model_out_equal = (morse_o_dut_1d == morse_o_ref);
  
  always @(posedge clk)
    morse_o_dut_1d <= morse_o_dut;
  
  morse_code_generator_ref #(.P_CLK_FREQ(100)) morse_code_generator_ref_inst (
    .clk(clk),
  	.rst_n(rst_n),
  	.letter_code_i(letter_code_i),
  	.letter_space_i(letter_space_i),
  	.word_space_i(word_space_i),
  	.start_i(start_i),
    .morse_o(morse_o_ref),
    .busy_o(busy_o_ref)
  );
  
  morse_code_generator_dut #(.P_CLK_FREQ(100)) morse_code_generator_dut_inst (
    .clk(clk),
  	.rst_n(rst_n),
  	.letter_code_i(letter_code_i),
  	.letter_space_i(letter_space_i),
  	.word_space_i(word_space_i),
  	.start_i(start_i),
    .morse_o(morse_o_dut),
    .busy_o(busy_o_dut)
  );
  
  always #5 clk = ~clk;  //clk frequency is 1Khzalways #5 clk = ~clk;  //clk frequency is 1Khz
  
  initial begin
    clk = 0;
    letter_code_i = 0;
    letter_space_i = 1;
    word_space_i = 1;
    start_i = 0;
    check_enable = 0;
    
    //Do reset and then count from 0
    rst_n = 1;
    #25;
    rst_n = 0;
    #15;
    rst_n = 1; check_enable = 1;
    
    wait (~busy_o_ref);
    #50;
    start_i = 1;
    #50;
    start_i = 0;
    wait (~busy_o_ref);
    
    
    letter_code_i = 40;
    word_space_i = 0;
    #17;
    start_i = 1;
    #50;
    start_i = 0;
    wait (~busy_o_ref);
    
    for (integer i=0; i<36; i++) begin
      letter_code_i = i;
      word_space_i = 0;
      #17;
      start_i = 1;
      #50;
      start_i = 0;
      wait (~busy_o_ref);
    end
    
    
    #100;
    
    $finish();
  end
  
  //Whenever one of inputs changes, test will fail if corresponding outputs of designs in both models are not identical
  always @(clk or rst_n or letter_code_i or letter_space_i or word_space_i or start_i) begin
    assert (~check_enable | two_model_out_equal) else $display ("Test Failed");
  end
  
  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
  end
  
endmodule
  
