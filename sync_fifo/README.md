# 📦 Sync FIFO Design (Verilog)

## 🧠 Overview
This project implements a **Synchronous FIFO (First-In-First-Out)** memory in Verilog. The design is parameterized for data width and depth, and uses an efficient **extra-bit pointer technique** to accurately detect full and empty conditions.

The FIFO operates in a **single clock domain**, ensuring reliable and predictable data transfer between write and read operations.

---

## ⚙️ Features
- Parameterized **DATA_WIDTH** and **DEPTH**
- Efficient **Full & Empty detection** using extra-bit pointer method
- Separate **Read and Write pointer logic**
- Synchronous **read/write operations**
- Synthesizable RTL design
- Verified through simulation, linting, and synthesis

---

## 🛠️ Tools Used
- **Design & Simulation:** Xilinx Vivado  
- **Synthesis:** Synopsys Design Compiler (`dc_shell`)  
- **Linting:** SpyGlass (`vc_static_shell`)  

---

## 📁 Project Structure
```text
FIFO/
├── async_fifo/
├── sync_fifo/
│   ├── synth/
│   │   ├── actual_dc_shell_out.png
│   │   ├── netlist.v
│   │   ├── partial_zoomed_view.png
│   │   └── top_module_synth.png
│   ├── waveforms/
│   │   ├── waveform_part1.png
│   │   ├── waveform_part2.png
│   │   └── waveform_part3.png
│   ├── lint_report.txt
│   ├── sync_fifo_rtl.v
│   └── sync_fifo_tb.v
```
---

## 🔍 Design Details
- **Clocking:** Single clock synchronous design  
- **Pointers:**  
  - Read Pointer (`rd_ptr`)  
  - Write Pointer (`wr_ptr`)  
- **Full Condition:**  
  Lower bits equal & MSB different  
- **Empty Condition:**  
  Both pointers equal  

---

## 🧪 Simulation Results

### Wavefor
![Waveform Part 1](waveforms/waveform_part1.png)  
![Waveform Part 2](waveforms/waveform_part2.png)  
![Waveform Part 3](waveforms/waveform_part3.png)  

---

## 🧾 Linting
Static analysis performed using SpyGlass.  
Results are available in:lint_report.txt

---

## ⚡ Synthesis

### Design Compiler Output
![DC Shell Output](synth/actual_dc_shell_out.png)

### Synthesized Netlist View
![Top Module Synthesis](synth/top_module_synth.png)

### Detailed View
![Zoomed View](synth/partial_zoomed_view.png)

- Synthesized using **Synopsys Design Compiler**
- Generated **gate-level netlist (`netlist.v`)**
- No critical synthesis issues observed

---

## 📌 Conclusion
This project demonstrates a complete digital design flow:

**RTL Design → Simulation → Linting → Synthesis**

The synchronous FIFO is successfully designed, verified, and synthesized, making it suitable for integration into larger digital systems.