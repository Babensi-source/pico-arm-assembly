# Raspberry Pi Pico in ARM Assembly and C

Small bare-metal style programs for the Raspberry Pi Pico (ARM Cortex-M0+). The same button and LED program is written several ways, moving from SDK functions down to direct hardware register access.

![ARM](https://img.shields.io/badge/ARM-Cortex--M0%2B-0091BD?logo=arm&logoColor=white) ![C](https://img.shields.io/badge/C-11-A8B9CC?logo=c&logoColor=white) ![Raspberry Pi](https://img.shields.io/badge/Raspberry%20Pi-Pico-A22846?logo=raspberrypi&logoColor=white)

## Programs

| Folder | Language | What it shows |
| --- | --- | --- |
| [01-array-average](01-array-average) | Assembly | A subroutine that averages eight numbers, using pointers, a loop and a bit shift |
| [02-led-buttons-sdk](02-led-buttons-sdk) | Assembly + C | Two buttons control two LEDs through C wrapper functions |
| [03-led-buttons-registers](03-led-buttons-registers) | Assembly | The same behaviour, reading and writing the GPIO registers directly |
| [04-led-buttons-c](04-led-buttons-c) | C | One and two LEDs, with the SDK and with registers |

## Register access

The Pico's single-cycle IO (SIO) block starts at `0xD0000000`.

| Offset | Register | Used for |
| --- | --- | --- |
| `0x04` | `GPIO_IN` | Reading the buttons |
| `0x14` | `GPIO_OUT_SET` | Turning LEDs on |
| `0x18` | `GPIO_OUT_CLR` | Turning LEDs off |

The set and clear registers change only the chosen pins, so no read-modify-write step is needed.

## Wiring

| Programs | LEDs | ON button | OFF button |
| --- | --- | --- | --- |
| 02 and 03 | GP0, GP1 | GP2 | GP3 |
| 04 | GP0, plus GP6 for two LEDs | GP1 | GP2 |

Buttons connect to GND and use the internal pull-ups, so a pressed button reads 0. Each LED needs a series resistor.

## Build

Requires the [Pico SDK](https://github.com/raspberrypi/pico-sdk), CMake and the Arm GNU toolchain.

```bash
export PICO_SDK_PATH=/path/to/pico-sdk
cmake -B build
cmake --build build
```

Hold BOOTSEL while plugging in the Pico, then copy a `.uf2` file from `build/` to it.

## Background

Built as a team of two for the course 1DT301 at Linnaeus University. The course supplied parts of the starting code.
