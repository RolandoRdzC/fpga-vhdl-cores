# FPGA VHDL cores

Digital design work in VHDL for an Intel Cyclone IV (EP4CE6, 50 MHz), from DSP filters to a sensorless BLDC motor controller. Everything is written structurally from small blocks (timers, latches, counters, shift registers), the way it was taught in my Digital Systems course at UAQ.

| Folder | What it does |
|---|---|
| [`motion/bldc-sensorless`](motion/bldc-sensorless) | Six-step sensorless BLDC control from back-EMF zero crossings |
| [`dsp/fir`](dsp/fir) | 32-tap linear-phase FIR filter, serial MAC |
| [`dsp/elliptic-notch`](dsp/elliptic-notch) | Elliptic IIR band-stop filter for 60 Hz hum |
| [`comms/spi-master`](comms/spi-master) | SPI master with configurable clock and word length |
| [`comms/uart-tx`](comms/uart-tx), [`comms/uart-rx`](comms/uart-rx) | UART 8N1 at 115200 baud |
| [`sensors/thermocouple`](sensors/thermocouple) | K-type thermocouple (MAX6675 over SPI) on a 7-segment display |
| [`motion/rc-servo`](motion/rc-servo) | RC servo signal, 1–2 ms pulse at 50 Hz |
| [`motion/pwm-complementary`](motion/pwm-complementary) | Complementary PWM with dead time |
| [`lib`](lib) | Shared building blocks |

## Sensorless BLDC controller

The motor runs without Hall sensors. Three LM311 comparators compare each phase against a resistive virtual neutral; in 120° commutation one phase is always floating, so its back-EMF crossing the neutral tells the FPGA when to commute.

- `HallZeroCross` synchronizes the comparator outputs and flags every edge
- `HallFSM` steps through the six commutation states
- Open-loop start-up ramp, then closed loop on the zero-crossing events, with a 2 ms blanking window to ignore the switching spike right after each commutation
- `DeadTimeGen` adds dead time to each half-bridge, and 8-bit PWM sets the duty

Power stage: three-phase inverter with IRFZ44N MOSFETs and IR2110 bootstrap drivers. It reached 8,000 RPM on a 1000 KV motor.

## FIR and elliptic filters

Both filters use a single multiplier and accumulator, stepping through the coefficient ROM once per input sample, which keeps the design small enough for the EP4CE6.

- **FIR:** 32 symmetric taps (linear phase), 16-bit input, 32-bit coefficients, 56-bit accumulator.
- **Elliptic notch:** IIR with feed-forward and feedback coefficient ROMs in 64-bit fixed point, designed in MATLAB to reject 60 Hz.

## Building

Each folder holds the sources of one Quartus project. Shared blocks live in `lib/`; where a design uses a block with a different interface, the folder carries its own copy. To check a design with GHDL:

```
ghdl -i --std=08 -fsynopsys lib/*.vhd dsp/fir/*.vhd
ghdl -m --std=08 -fsynopsys digitalFIR
```

## License

MIT
