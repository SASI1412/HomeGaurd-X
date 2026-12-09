<div align="center">

# HomeGuard-X

### A synthesis-verified, multi-module smart-home controller built in Verilog for Artix-7

**Not an IoT app mock-up: a hardware-oriented RTL prototype with simulation evidence, Vivado implementation reports, and a generated bitstream artifact.**

[Architecture](#architecture) · [Interactive demo](#interactive-control-panel) · [Verification](#verification--evidence) · [FPGA results](#fpga-implementation) · [Build guide](#reproduce-the-design)

<br />

![Language](https://img.shields.io/badge/RTL-Verilog-2A6DB2?style=for-the-badge&logo= Verilog&logoColor=white)
![Target](https://img.shields.io/badge/Target-Artix--7-6B4EFF?style=for-the-badge)
![Tool](https://img.shields.io/badge/Tool-Vivado%202025.2-EF7B4D?style=for-the-badge)
![Status](https://img.shields.io/badge/Implementation-Synthesized%20%26%20Routed-18864B?style=for-the-badge)

</div>

---

## At a glance

HomeGuard-X implements a small **parallel hardware control system**: clocked RTL evaluates temperature, ambient-light, and motion inputs and drives fan, room-light, buzzer, and security-LED outputs. Configuration thresholds are stored in registers; the security controller is an FSM. The design is integrated at `top_level_controller` and targeted to an **AMD/Xilinx Artix-7 `xc7a200tfbg676-2`** device.

| What | Evidence in this repository |
|---|---|
| Synthesizable RTL | Six Verilog modules in [`HDL Source  Codes/`](HDL%20Source%20%20Codes/) |
| Simulation artifacts | Six testbench files and six waveform images in [`Testbenches/`](Testbenches/) and [`Simulation Waveforms/`](Simulation%20Waveforms/) |
| FPGA implementation | Vivado synthesis, utilization, clock, and power-optimization reports, plus implementation snapshots |
| Bitstream artifact | [`top_level_controller.bit`](FPGA%20Implementation/bitstream/top_level_controller.bit) |
| Full project report | [`FINAL REPORT.docx`](FINAL%20REPORT.docx) |

> **Evidence, carefully stated:** the checked-in Vivado synthesis log reports successful synthesis with **0 errors, 0 critical warnings, and 0 warnings**. A separate utilization report identifies the design state as **Routed**, and a `.bit` file is present. These artifacts demonstrate an FPGA implementation flow; they do not, by themselves, establish that the bitstream was programmed onto a physical board or that external sensors/actuators were tested on hardware. See [FPGA implementation](#fpga-implementation) for report caveats.

## Interactive control panel

GitHub README pages do not run custom JavaScript, so this is a **click-to-expand, illustrative control panel**—not a live connection to the FPGA. Expand a card to see what the corresponding RTL input/output represents and how to reason about it. The RTL uses digital 8-bit input values; this repository does not show an ADC, sensor bus, or browser-to-board interface.

<details>
<summary>🌡️ Climate control — temperature input and fan output</summary>

**Inputs:** `temp_value[7:0]`, configured `temp_threshold[7:0]`  
**Output:** `fan_on`

The fan controller asserts `fan_on` when `temp_value > temp_threshold`. It also contains an overheat-alarm timer. The top-level module leaves the controller's `overheat_alarm` output unconnected, so the top-level interface exposes the fan but not that alarm signal.

</details>

<details>
<summary>💡 Ambient lighting — light-level input and room-light output</summary>

**Inputs:** `light_level[7:0]`, configured `light_threshold[7:0]`  
**Output:** `room_light`

The light controller asserts its output when `light_level < light_threshold`; reset clears the output. The top-level signal is named `room_light` and is connected to the module's `room_lights` output.

</details>

<details>
<summary>🚨 Intrusion response — motion input, buzzer, and security LEDs</summary>

**Input:** `motion_detected`  
**Outputs:** `buzzer_on`, `security_leds`

The controller has `IDLE`, `BUZZER`, and `BLINK` states. Motion starts the buzzer phase; the counter advances to the LED phase, which returns to idle after motion is no longer detected. Vivado's synthesis log reports that it inferred and one-hot encoded this FSM.

</details>

<details>
<summary>🎚️ Configuration — threshold registers</summary>

On a clock edge, `write_enable` stores the 8-bit temperature and light thresholds. Synchronous `reset` clears both registers. These values feed the climate and lighting controllers.

</details>

### Try the bundled top-level scenario

The top-level testbench sets thresholds to **50** (temperature) and **40** (light), then applies a temperature value of **60**, a light level of **20**, and a motion event. Based on the RTL comparisons, those input conditions exercise the fan-on, room-light-on, and intrusion-response paths. Open the waveform to inspect the actual simulated transitions:

[![Top-level integration waveform](Simulation%20Waveforms/top_level_integration.png)](Simulation%20Waveforms/top_level_integration.png)

*The panel above documents the design behavior; it does not simulate or control the design inside this README.*

## Architecture

```mermaid
flowchart LR
    T["Temperature<br/>8-bit input"] --> FC["Temperature / fan controller"]
    L["Light level<br/>8-bit input"] --> LC["Light controller"]
    M["Motion detected"] --> IA["Intruder alert FSM"]
    WE["Write enable + threshold inputs"] --> CFG["Configuration registers"]
    CFG -->|temp threshold| FC
    CFG -->|light threshold| LC
    FC --> FAN["fan_on"]
    LC --> LIGHT["room_light"]
    IA --> BUZZ["buzzer_on"]
    IA --> LED["security_leds"]
    CLK["Clock + synchronous reset"] --> CFG
    CLK --> FC
    CLK --> LC
    CLK --> IA
```

The controllers are separate RTL blocks connected by `top_level_controller`. The repository also contains a standalone `timer_counter` module; it is **not instantiated by the current top-level controller**.

<details>
<summary>View the checked-in top-level architecture diagram</summary>

![HomeGuard-X top-level block diagram](Architecture%20Diagrams/main%20block%20diagram.png)

</details>

### Modules

| Module | Responsibility | Main behavior |
|---|---|---|
| `top_level_controller` | Integrates the system | Connects configuration registers and the three controllers |
| `config_registers` | Stores thresholds | Synchronously writes or resets two 8-bit threshold registers |
| `temp_fan_controller` | Temperature response | Turns the fan on above threshold; includes a timed overheat-alarm output |
| `light_controller` | Ambient-light response | Turns room lights on below threshold |
| `intruder_alert_controller` | Motion response | FSM-controlled buzzer phase followed by security-LED phase |
| `timer_counter` | Reusable timing logic | Generates 1 s / 2 s pulses and a slow clock; currently standalone |

## Verification & evidence

### Behavioral simulation

The repository includes dedicated testbenches for the configuration registers, intrusion controller, light controller, temperature/fan controller, timer counter, and integrated top-level controller. Corresponding waveform captures are available under [`Simulation Waveforms/`](Simulation%20Waveforms/).

<details>
<summary>Browse controller waveforms</summary>

| Block | Waveform |
|---|---|
| Configuration registers | [Open waveform](Simulation%20Waveforms/register_configuration.png) |
| Intruder alert FSM | [Open waveform](Simulation%20Waveforms/intruder_alert_controller.png) |
| Light controller | [Open waveform](Simulation%20Waveforms/light_controller.png) |
| Temperature / fan controller | [Open waveform](Simulation%20Waveforms/temp_fan_controller.png) |
| Timer counter | [Open waveform](Simulation%20Waveforms/timer_counter.png) |
| Top-level integration | [Open waveform](Simulation%20Waveforms/top_level_integration.png) |

</details>

### FPGA implementation evidence

The checked-in Vivado reports identify **Vivado 2025.2** and target part **`xc7a200tfbg676-2`**. The utilization report records a routed design and reports:

| Reported resource | Used | Device availability | Reported utilization |
|---|---:|---:|---:|
| Slice LUTs | 23 | 134,600 | 0.02% |
| Slice registers | 54 | 269,200 | 0.02% |
| Slices | 20 | 33,650 | 0.06% |
| Bonded IOBs | 40 | 400 | 10.00% |
| BUFGCTRL | 1 | 32 | 3.13% |
| Block RAM / DSP | 0 / 0 | 365 / 740 | 0% / 0% |

These are values transcribed from the committed reports, not independently rerun measurements. The synthesis log also says **“No constraint files found”** during synthesis, while a very small XDC file exists in the repository. Consequently, this README does **not** claim a verified clock target, timing closure, or timing margin. Check the reports and constraints for the exact run context before relying on timing or board-specific pin assignments.

<details>
<summary>Open implementation snapshots</summary>

| Artifact | Preview |
|---|---|
| Synthesis success | [View snapshot](FPGA%20Implementation/implementation%20snapshots/synthesis_success.png) |
| FPGA placement | [View snapshot](FPGA%20Implementation/implementation%20snapshots/fpga_placement.png) |
| Timing summary | [View snapshot](FPGA%20Implementation/implementation%20snapshots/timing_summary.png) |
| Utilization | [View snapshot](FPGA%20Implementation/implementation%20snapshots/utilization_report.png) |
| Implemented schematic | [View snapshot](FPGA%20Implementation/implementation%20snapshots/schematic%20diagram.png) |

</details>

### Browse the source and reports

- [Verilog source modules](HDL%20Source%20%20Codes/)
- [Testbenches](Testbenches/)
- [Simulation waveforms](Simulation%20Waveforms/)
- [Architecture diagrams](Architecture%20Diagrams/)
- [Synthesis report](FPGA%20Implementation/reports/synthesis_report.txt)
- [Utilization report](FPGA%20Implementation/reports/utilization_report.txt)
- [Clock utilization report](FPGA%20Implementation/reports/clock_utilization_report.txt)
- [Power optimization report](FPGA%20Implementation/reports/power_opt.txt)
- [FPGA constraints](FPGA%20Implementation/constraints/top_level_controller.xdc)
- [Full final report](FINAL%20REPORT.docx)
- [Generated bitstream](FPGA%20Implementation/bitstream/top_level_controller.bit)

## Reproduce the design

### Simulate with Icarus Verilog

From the repository root, an example top-level simulation command is:

```bash
mkdir -p build
iverilog -g2012 -s tb_top_level_controller -o build/homeguard_sim \
  "HDL Source  Codes/config_registers.v" \
  "HDL Source  Codes/intruder_alert_controller.v" \
  "HDL Source  Codes/light_controller.v" \
  "HDL Source  Codes/temp_fan_controller.v" \
  "HDL Source  Codes/top_level_controller.v" \
  Testbenches/tb_top_level_controller.v
vvp build/homeguard_sim
```

This compiles and runs the bundled integrated testbench. To inspect signal transitions, run a simulator that can emit or display waveforms; the committed waveform images are provided as reference artifacts. The standalone timer testbench can be run separately with `timer_counter.v` and `tb_timer_counter.v`.

### Open in Vivado

1. Create or open a Vivado project for **`xc7a200tfbg676-2`**.
2. Add the Verilog files under [`HDL Source  Codes/`](HDL%20Source%20%20Codes/) as design sources and select `top_level_controller` as the top module.
3. Add [`top_level_controller.xdc`](FPGA%20Implementation/constraints/top_level_controller.xdc) only after confirming its clock and pin constraints match your specific board.
4. Add the desired testbench from [`Testbenches/`](Testbenches/) as a simulation source and run behavioral simulation.
5. Run synthesis and implementation; inspect timing and I/O warnings before generating a new bitstream.

> **Hardware safety and bring-up:** the current top-level ports are digital logic interfaces, not conditioned connections for household mains, motors, or raw sensors. Use appropriate isolated driver circuitry and sensor interfaces, confirm the board pinout and I/O voltage standards, and validate safely before connecting real loads. The checked-in `.bit` file is an artifact, not proof of a physical deployment.

## Project report

For the fuller project narrative, design rationale, and report material, see **[FINAL REPORT.docx](FINAL%20REPORT.docx)**. The source, waveforms, and implementation evidence linked above are included so reviewers can inspect the RTL and artifacts directly.

---

<div align="center">

**HomeGuard-X — smart-home control expressed as synthesizable hardware.**

</div>
