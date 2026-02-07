# VLSI_4Bit_Down_Counter
4-bit down counter designed in Verilog, implemented through OpenLane, and verified using IRSIM.

# 📚 Table of Contents
1. [Overview](#1-overview)
2. [Tools](#2-tools)
3. [How to Run](#3-how-to-run)
3. [Results](#4-results)

---

# 1. Overview
This project presents a 4-bit synchronous down counter designed using Verilog HDL and implemented through the OpenLane digital design flow targeting the SkyWater 130nm technology. The counter decrements its output value on each active clock edge, representing a fundamental sequential logic block commonly used in digital control and timing circuits.

The design follows a complete RTL-to-GDS workflow, including synthesis, floorplanning, placement, clock tree synthesis, and routing. Post-layout functional verification using IRSIM confirms correct counter operation after physical implementation, demonstrating proficiency in digital ASIC design and open-source EDA tool integration.
---
# 2. Tools
| Tool | Function | Status |
|------|----------|--------|
| **Magic** | VLSI layout editor | ✅ Core |
| **Irsim** | Digital Simulator | ✅ Core |
| **Docker** | Container platform | ✅ Core |
| **KLayout** | Layout viewer | ✅ Core |
---

# 3. How to Run

## 3.1 Run RTL to GDS
- Move the `4Bit_Down_Counter` folder into the `OpenLane/designs` directory.
- Open a terminal in the OpenLane root directory and run `make mount`.
- Execute the OpenLane flow using:
```bash
./flow.tcl -design cnt_down4
```
- Wait for the flow to complete successfully without errors.

## 3.2 Load Design
- Open Folder design Terminal
- in klayout `klayout cnt_down4.gds`
- in magic vlsi `magic cnt_down4.mag`

## 3.3 Run Simulation
- `irsim sky130A_tt_nom_27.prm cnt_down4.sim`
- in irsim terminal `source tb_clock.cmd` for **clock period testbench** and `source tb_renable.cmd` for **reset and enable** testbench




---
# 4. Results

## 4.1 Layout 4 Bit Down COunter from OpenLane
This figure shows the **final physical layout of the 4-bit down counter** generated using the 
**OpenLane RTL-to-GDS flow** and viewed in **KLayout**. The design is implemented using 
standard cells from the SkyWater 130nm library, with automated floorplanning, placement, 
clock tree synthesis, and routing. Power rails, signal routing, and I/O pin connections 
are clearly organized, demonstrating a complete and DRC-clean digital physical design.

![Layout](Assets/Layout.jpg)


## 4.2 Functional Simulation – Clock Period Test
This simulation result verifies the **counting behavior of the 4-bit down counter under a 
continuous clock signal**. The simulation is executed over **three consecutive clock periods (3T)**, 
and the output bits `q[3:0]` consistently decrement on each active clock edge, cycling through 
hexadecimal values from `F` down to `0`.  

The consistent behavior observed across all periods confirms correct **sequential operation**, 
stable clock synchronization, and reliable state transitions of the counter throughout the 
simulation duration.

![tb_period](Assets/TB_%20Period.png)


## 4.3 Functional Simulation – Reset and Enable Control
This figure demonstrates the effect of **reset (`rst`) and enable (`enable`) control signals** 
on the down counter operation. When `rst` is asserted, the output is forced to a known state 
(`Q = F`). When `enable` is deasserted, the counter holds its current value, confirming proper 
state retention. Once `enable` is reasserted, the counter resumes normal down-counting behavior, 
validating correct control logic implementation.

![tb_renable](Assets/TB_Rst&Enable.png)



--- 

<div align="center">

THANK YOU

</div>