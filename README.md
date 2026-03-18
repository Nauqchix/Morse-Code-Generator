Morse Code Generator (Verilog)
Overview

This project implements a Morse Code Generator using Verilog HDL. The system converts input characters into Morse code signals and generates a timed digital waveform based on standard Morse timing rules.

Architecture

The design consists of the following main modules:

morse_decoder: Converts input character codes into Morse bit patterns and corresponding lengths

fsm_controller: Controls the transmission process using a finite state machine

half_second_pulse: Generates the base timing unit for Morse signaling

half_second_pulse_counter: Counts time units for symbol and spacing control

morse_output: Produces the output waveform and busy signal

Timing Specification
Element	Duration
Dot	1 unit
Dash	3 units
Gap between symbols	1 unit
Gap between letters	3 units
Gap between words	7 units
Interface
Inputs

clk: System clock

rst_n: Active-low reset

letter_code_i: Encoded input character

start_i: Start signal

letter_space_i: Letter spacing indicator

word_space_i: Word spacing indicator

Outputs

morse_o: Morse code output signal

busy_o: Indicates ongoing transmission

Key Design Notes

The start_i signal is converted into a one-cycle pulse for reliable FSM triggering

The FSM manages symbol generation, spacing, and overall transmission flow

Usage

Provide a valid letter_code_i

Assert start_i for one cycle

Monitor morse_o for output waveform

Wait until busy_o is low before sending the next character

Author

Nguyen Hoang Quan
