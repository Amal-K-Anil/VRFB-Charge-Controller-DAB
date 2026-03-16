# VRFB-Charge-Controller-DAB

## Project Overview
This project focuses on the design and implementation of a 100W charge controller specifically for **Vanadium Redox Flow Batteries (VRFBs)**. VRFBs are ideal for long-term renewable energy storage due to their 15–25 year lifespan and deep discharge capabilities. The system utilizes a **Dual Active Bridge (DAB) converter** architecture to provide efficient power transfer from a 24V solar PV module to a 12V battery stack.

---

## Technical Specifications
* **Power Rating:** 100 W peak power capability.
* **Charging Method:** Three-stage algorithm (Constant Current - Constant Current - Constant Voltage).
* **Topology:** Isolated Dual Active Bridge (DAB) bidirectional DC-DC converter.
* **Switching Frequency:** 20 kHz.
* **Control Hardware:** ATMega 2560 (Arduino Mega).

---

## Hardware Design
The hardware was developed with a focus on high-efficiency power delivery and galvanic isolation.
* **Inductance Selection:** A 39mH coupling inductor was sized to manage current ripple (calculated at 20%).
* **Capacitance Selection:** A 330µF output filter was implemented to achieve a stable 12V output with minimal voltage ripple (1%).
* **Switching Components:** Integrated SPP20N60C3 MOSFETs and IR2110 gate drivers.
* **Safety Features:** Utilized UF4007 ultra-fast bootstrap diodes to prevent charge leakage and ensure reliable high-side triggering.

---

## Simulation and Results
The system logic was modeled and validated in **MATLAB/Simulink** before physical implementation.
* **SPS Modulation:** Implemented Single Phase Shift (SPS) modulation to control power flow by adjusting the phase angle between the primary and secondary bridges.
* **Steady-State Performance:** Simulation results demonstrated that the output voltage reaches a desired steady state in under 0.0005s, minimizing transient losses.
* **Efficiency:** Achieved a stable output voltage of 12V and current of 8.6A with a justified voltage drop of only 0.5V from the source.

---

## Repository Content
* **/docs**: Full technical [VRFB_Charge_Controller_Final_Report.pdf](./docs/VRFB_Charge_Controller_Final_Report.pdf) and [VRFB_Charge_Controller_Presentation.pdf](./docs/VRFB_Charge_Controller_Presentation.pdf).
* **/hardware**: [KiCad Schematic (Fig 6.1)](./hardware/DAB_Schematic.png), [PCB Layout (Fig 6.2)](./hardware/PCB_Layout.png), and [3D View (Fig 6.3)](./hardware/PCB_Top_View.png).
* **/simulation**: Visual blocks of the [Simulink system (Fig 5.1)](./simulation/System_Overview.png), [PWM generator (Fig 5.2)](./simulation/PWM_Generator_Module.png), [PWM logic (Fig 5.3)](./simulation/PWM_Logic_Diagram.png), and [VRFB battery model (Fig 5.5)](./simulation/VRFB_Battery_Model.png).
* **/waveforms**: Recorded characteristics for [Input Voltage (Fig 7.1)](./waveforms/Input_Voltage.png), [Transformer Current (Fig 7.2)](./waveforms/Transformer_Primary_Current.png), [PWM Signals (Fig 7.3)](./waveforms/PWM_Switching_Signals.png), [Output Voltage (Fig 7.4)](./waveforms/Output_Voltage.png), and [Output Current (Fig 7.5)](./waveforms/Output_Current.png).
* **/software**: [MATLAB source code](./software/PWM_Logic.m) for the PWM generation logic.
* **/implementation**: Documentation of the [completed physical hardware prototype (Fig 7.6)](./implementation/Hardware_Prototype.jpg).

---

## Authors
* **Amal K A**
* **Joseph Joyson**
* **Mohammed Mushthaq P C**
* **Mohith Mohan P V**

*Project guided by Dr. Arlene Davidson, Department of Electrical and Electronics Engineering.*