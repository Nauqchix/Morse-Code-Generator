module morse_code_generator_dut (
  input clk,
  input rst_n,
  input [5:0] letter_code_i,
  input letter_space_i,
  input word_space_i,
  input start_i,
  output morse_o,
  output busy_o
);
  parameter P_CLK_FREQ = 100;
  
  reg start_i_1d;
  wire start;
  wire [4:0] result;
  wire [2:0] len;
  wire tick_o;
  wire on;
  wire srst;
  wire [3:0] counter;
  wire [1:0] get_space_code;
  wire [3:0] get_state;
  //TBD

  half_second_pulse half_sec_pulse_inst (
    .clk(clk),
    .rst_n(rst_n),
    .enable_i(on),
    .half_sec_pulse_o(tick_o)
  );
  half_second_pulse_counter half_sec_pulse_counter_inst (
    .clk(clk),
    .rst_n(rst_n),
    .srst_i(srst),
    .incr_i(tick_o),
    .half_sec_pulse_counter_o(counter)
  );
  fsm_controller fsm_controller_inst (
    .clk(clk),
    .rst_n(rst_n),
    .start_i(start),
    .half_sec_pulse_i(tick_o),
    .code_i(result),
    .code_length_i(len),
    .space_code_i(get_space_code),
    .half_sec_pulse_counter_i(counter),
    .half_sec_pulse_counter_srst_o(srst),
    .state_o(get_state),
    .half_sec_pulse_en_o(on)
  );

  morse_decoder morse_decoder_inst (
    .letter_code_i(letter_code_i),
    .letter_space_i(letter_space_i),
    .word_space_i(word_space_i),
    .code_o(result),
    .code_length_o(len),
    .space_code_o(get_space_code)
  );
  morse_output morse_output_inst (
    .current_state_i(get_state),
    .morse_o(morse_o),
    .busy_o(busy_o)
  );
  
  
  //one-cycle delay of start_i
  //  clk         __|``|__|``|__
  //
  //  start_i     _____|````````
  //
  //  start_i_1d  ________|`````
  //
  //  start       _____|``|_____
  always @(posedge clk or negedge rst_n) begin
    if (~rst_n)
      start_i_1d <= 1'b0;
    else
      start_i_1d <= start_i;
  end
  
  assign start = start_i & ~start_i_1d; //Detect positive egde of start_i
  
  //TBD
  
endmodule

module half_second_pulse (
  input clk,
  input rst_n,
  input enable_i,
  output half_sec_pulse_o  
);
  parameter P_COUNT_MAX = 49; 
  parameter P_COUNT_BITWIDTH = $clog2(P_COUNT_MAX)+1;
  
  //TBD
  reg [P_COUNT_BITWIDTH-1:0] count;
  always @(posedge clk or negedge rst_n) begin
    if(~rst_n) begin
        count <= 0;
    end else begin
    if (enable_i) begin
        if(count == P_COUNT_MAX) begin
            count <= 0;
        end else
            count <= count + 1;
    end
    else count <= 0;
    end
   end
  assign half_sec_pulse_o = (count == P_COUNT_MAX);

endmodule


module morse_decoder (
  input [5:0] letter_code_i,
  input letter_space_i,
  input word_space_i,
  output reg [4:0] code_o,
  output reg [2:0] code_length_o,
  output [1:0] space_code_o
);
  //TBD
  assign space_code_o = ((word_space_i == 1) ? 2'b11 : ((letter_space_i == 1) ? 2'b10 : 2'b00));
    always @(*) begin
    case(letter_code_i)
      6'd0: begin
        code_o = 5'b01000;
        code_length_o = 3'd2;
      end
      6'd1: begin
        code_o = 5'b10000;
        code_length_o = 3'd4;
      end
      6'd2: begin
         code_o = 5'b10100;
         code_length_o = 3'd4;
      end
      6'd3: begin
         code_o = 5'b10000;
         code_length_o = 3'd3;
      end
      6'd4: begin
        code_o = 5'b00000;
        code_length_o = 3'd1;
      end
      6'd5: begin
        code_o = 5'b00100;
        code_length_o = 3'd4;
      end
      6'd6: begin
        code_o = 5'b11000;
        code_length_o = 3'd3;
      end
      6'd7: begin
        code_o = 5'b00000;
        code_length_o = 3'd4;
      end
      6'd8: begin
        code_o = 5'b00000;
        code_length_o = 3'd2;
      end
      6'd9: begin
        code_o = 5'b01110;
        code_length_o = 3'd4;
      end
      6'd10: begin
        code_o = 5'b10100;
        code_length_o = 3'd3;
      end
      6'd11: begin
        code_o = 5'b01000;
        code_length_o = 3'd4;
      end
      6'd12: begin
        code_o = 5'b11000;
        code_length_o = 3'd2;
      end
      6'd13: begin
        code_o = 5'b10000;
        code_length_o = 3'd2;
      end
      6'd14: begin
        code_o = 5'b11100;
        code_length_o = 3'd3;
      end
      6'd15: begin
        code_o = 5'b01100;
        code_length_o = 3'd4;
      end
      6'd16: begin
        code_o = 5'b11010;
        code_length_o = 3'd4;
      end
      6'd17: begin
        code_o = 5'b01000;
        code_length_o = 3'd3;
      end
      6'd18: begin
        code_o = 5'b00000;
        code_length_o = 3'd3;
      end
      6'd19: begin
        code_o = 5'b10000;
        code_length_o = 3'd1;
      end
      6'd20: begin
        code_o = 5'b00100;
        code_length_o = 3'd3;
      end
      6'd21: begin
        code_o = 5'b00010;
        code_length_o = 3'd4;
      end
      6'd22: begin
        code_o = 5'b01100;
        code_length_o = 3'd3;
      end
      6'd23: begin
        code_o = 5'b10010;
        code_length_o = 3'd4;
      end
      6'd24: begin
        code_o = 5'b10110;
        code_length_o = 3'd4;
      end
      6'd25: begin
        code_o = 5'b11000;
        code_length_o = 3'd4;
      end
      6'd26: begin
        code_o = 5'b01111;
        code_length_o = 3'd5;
      end
      6'd27: begin
        code_o = 5'b00111;
        code_length_o = 3'd5;
      end
      6'd28: begin
        code_o = 5'b00011;
        code_length_o = 3'd5;
      end
      6'd29: begin
        code_o = 5'b00001;
        code_length_o = 3'd5;
      end
      6'd30: begin
        code_o = 5'b00000;
        code_length_o = 3'd5;
      end
      6'd31: begin
        code_o = 5'b10000;
        code_length_o = 3'd5;
      end
      6'd32: begin
        code_o = 5'b11000;
        code_length_o = 3'd5;
      end
      6'd33: begin
        code_o = 5'b11100;
        code_length_o = 3'd5;
      end
      6'd34: begin
        code_o = 5'b11110;
        code_length_o = 3'd5;
      end
      default: begin
        code_o = 5'b11111;
        code_length_o = 3'd5;
      end
    endcase
 end
endmodule


module half_second_pulse_counter (
  input clk,
  input rst_n,
  input srst_i,
  input incr_i,
  output reg [3:0] half_sec_pulse_counter_o  
);
  //TBD
  always @(posedge clk or negedge rst_n) begin
     if (~rst_n) half_sec_pulse_counter_o <= 4'd0;
     else if (srst_i) half_sec_pulse_counter_o <= 0;
     else if (incr_i) half_sec_pulse_counter_o <= half_sec_pulse_counter_o + 4'd1;
  end
  
endmodule
       
module fsm_controller (
  input clk,
  input rst_n,
  input start_i,
  input half_sec_pulse_i,
  input [4:0] code_i,
  input [2:0] code_length_i,
  input [1:0] space_code_i,
  input [3:0] half_sec_pulse_counter_i,
  output half_sec_pulse_counter_srst_o,
  output reg [3:0] state_o,
  output half_sec_pulse_en_o
);
  //TBD
  reg [3:0] next_state;
  localparam IDLE = 4'd0;
  localparam LED_ON_0 = 4'd1;
  localparam LED_OFF_0 = 4'd2;
  localparam LED_ON_1 = 4'd3;
  localparam LED_OFF_1 = 4'd4;
  localparam LED_ON_2 = 4'd5;
  localparam LED_OFF_2 = 4'd6;
  localparam LED_ON_3 = 4'd7;
  localparam LED_OFF_3 = 4'd8;
  localparam LED_ON_4 = 4'd9;
  localparam SPACE_OFF = 4'd10;

  always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
      state_o <= IDLE;
    end
    else begin
      state_o <= next_state;
    end
  end
    always @(*) begin
      next_state = state_o;
    case(state_o)
    IDLE: begin 
      if(start_i) next_state = LED_ON_0;
    end
    LED_ON_0: begin
      if (half_sec_pulse_i && ((~code_i[4] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[4] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd1) && (space_code_i != 2'b0)))
      next_state = SPACE_OFF;
      else if (half_sec_pulse_i && ((~code_i[4] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[4] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd1) && (space_code_i == 2'b0)))
      next_state = IDLE; 
      else if (half_sec_pulse_i && ((~code_i[4] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[4] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i != 3'd1)))
      next_state = LED_OFF_0;
    end 
    LED_OFF_0: begin
      if (half_sec_pulse_i) next_state = LED_ON_1;
    end
    LED_ON_1: begin
      if (half_sec_pulse_i && ((~code_i[3] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[3] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd2) && (space_code_i != 2'b0)))
      next_state = SPACE_OFF;
      else if (half_sec_pulse_i && ((~code_i[3] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[3] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd2) && (space_code_i == 2'b0)))
      next_state = IDLE; 
      else if (half_sec_pulse_i && ((~code_i[3] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[3] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i != 3'd2)))
      next_state = LED_OFF_1;
    end
    LED_OFF_1: begin
      if (half_sec_pulse_i) next_state = LED_ON_2;
    end
    LED_ON_2: begin
      if (half_sec_pulse_i && ((~code_i[2] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[2] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd3) && (space_code_i != 2'b0)))
      next_state = SPACE_OFF;
      else if (half_sec_pulse_i && ((~code_i[2] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[2] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd3) && (space_code_i == 2'b0)))
      next_state = IDLE; 
      else if (half_sec_pulse_i && ((~code_i[2] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[2] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i != 3'd3)))
      next_state = LED_OFF_2;
    end
    LED_OFF_2: begin
      if (half_sec_pulse_i) next_state = LED_ON_3;
    end
    LED_ON_3: begin
      if (half_sec_pulse_i && ((~code_i[1] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[1] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd4) && (space_code_i != 2'b0)))
      next_state = SPACE_OFF;
      else if (half_sec_pulse_i && ((~code_i[1] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[1] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i == 3'd4) && (space_code_i == 2'b0)))
      next_state = IDLE; 
      else if (half_sec_pulse_i && ((~code_i[1] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[1] && (half_sec_pulse_counter_i == 4'd2))) && ((code_length_i != 3'd4)))
      next_state = LED_OFF_3;
    end
    LED_OFF_3: begin
      if (half_sec_pulse_i) next_state = LED_ON_4;
    end
    LED_ON_4: begin
      if (half_sec_pulse_i && ((~code_i[0] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[0] && (half_sec_pulse_counter_i == 4'd2))) && ((space_code_i != 2'b0)))
      next_state = SPACE_OFF;
      else if (half_sec_pulse_i && ((~code_i[0] && (half_sec_pulse_counter_i == 4'd0)) || (code_i[0] && (half_sec_pulse_counter_i == 4'd2))) && ((space_code_i == 2'b0)))
      next_state = IDLE; 
    end
    SPACE_OFF: begin
      if (half_sec_pulse_i && (space_code_i == 2'd2) && (half_sec_pulse_counter_i == 3'd2)) begin
        next_state = IDLE;
      end
    else if (half_sec_pulse_i && (space_code_i == 2'd3) && (half_sec_pulse_counter_i == 3'd6)) begin
        next_state = IDLE;
    end
    end
    default: begin 
      next_state = IDLE;
    end
    endcase
  end
  assign half_sec_pulse_en_o = (state_o != IDLE) ? 1'b1 : 1'b0;
  assign half_sec_pulse_counter_srst_o = (state_o != next_state) ? 1'b1 : 1'b0;
  
endmodule
       
module morse_output (
  input [3:0] current_state_i,
  output morse_o,
  output busy_o
);
  //TBD
  assign morse_o = (current_state_i == 4'd1 || current_state_i == 4'd3 || current_state_i == 4'd5 || current_state_i == 4'd7 || current_state_i == 4'd9 ) ? 1'b1 : 1'b0;
  assign busy_o = (current_state_i != 4'd0) ? 1'b1 : 1'b0;
  

  
endmodule
         
         
