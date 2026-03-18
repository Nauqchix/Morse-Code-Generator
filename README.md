# Morse Code Generator (Verilog)

## Overview
This project implements a Morse Code Generator in Verilog HDL.  
It converts encoded input characters into Morse code and generates a timed digital output waveform based on standard Morse timing rules.

## Architecture
The design is organized into the following modules:

- **morse_decoder**  
  Converts the input character code into a Morse bit pattern, code length, and spacing information.

- **fsm_controller**  
  Controls symbol transmission and spacing using a finite state machine.

- **half_second_pulse**  
  Generates the base timing pulse for Morse code signaling.

- **half_second_pulse_counter**  
  Counts Morse timing units for dot, dash, and spacing control.

- **morse_output**  
  Drives the Morse output waveform and busy indicator.

## Timing Specification

| Element | Duration |
|--------|----------|
| Dot | 1 unit |
| Dash | 3 units |
| Gap between symbols | 1 unit |
| Gap between letters | 3 units |
| Gap between words | 7 units |

## Interface

### Inputs
- `clk` : system clock
- `rst_n` : active-low reset
- `letter_code_i` : encoded input character
- `start_i` : transmission start signal
- `letter_space_i` : letter spacing indicator
- `word_space_i` : word spacing indicator

### Outputs
- `morse_o` : Morse code output waveform
- `busy_o` : transmission busy flag

## Design Notes
- `start_i` is converted into a one-cycle pulse for reliable FSM triggering.
- The FSM controls symbol generation, inter-symbol gaps, and spacing between letters or words.

## Usage
1. Apply a valid value to `letter_code_i`.
2. Assert `start_i` to begin transmission.
3. Observe the Morse waveform on `morse_o`.
4. Wait until `busy_o` returns low before sending the next character.

## Author
Nguyen Hoang Quan
