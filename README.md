# FIFO (Sync and Async)

---

## 📌 Overview

This project presents a complete implementation of both **Synchronous FIFO** and **Asynchronous FIFO** designs in Verilog, along with their verification, linting, and synthesis flows. The goal of this project is to provide a deep understanding of FIFO architectures, especially focusing on real-world hardware challenges such as **clock domain crossing (CDC)**, **data integrity**, and **timing correctness**.

The synchronous FIFO is implemented using a single clock domain, making it relatively straightforward in terms of control logic and timing. In contrast, the asynchronous FIFO operates across two independent clock domains, requiring careful handling of metastability and synchronization using Gray-coded pointers and multi-flop synchronizers.

The project is structured to reflect an industry-style workflow:

* RTL design and modularization
* Functional verification using simulation
* Static lint analysis for code quality
* Logic synthesis using standard cell libraries

Waveforms, synthesis reports, and lint outputs are included to validate correctness and provide insight into internal behavior. This project emphasizes not just implementation, but also **debugging, verification strategy, and design robustness**, making it suitable for both academic learning and interview preparation.

---

## ⚙️ Tools and Flow

| Stage                | Tool Used             |
|----------------------|-----------------------|
| Design and Simulation|     Xilinx Vivado     |
| Linting              | vc_static_shell       |
| Synthesis            | dc_shell              |

---

## 📂 Project Structure

```text
FIFO/
├── async_fifo
│   ├── rtl
│   │   ├── mem.v
│   │   ├── reader.v
│   │   ├── sync.v
│   │   ├── top.v
│   │   └── writer.v
│   ├── synth
│   │   ├── async_fifo_netlist.v
│   │   ├── circuit_level_synthesis.png
│   │   ├── circuit_level_zoomed.png
│   │   └── module_level_synthesis.png
│   ├── tb
│   │   └── async_fifo_tb.v
│   ├── waveforms
│   │   ├── wave_form_order.png
│   │   ├── wave_form_part1.png
│   │   ├── wave_form_part2.png
│   │   ├── wave_form_part3.png
│   │   ├── wave_form_part4.png
│   │   ├── wave_form_part5.png
│   │   ├── wave_form_part6.png
│   │   └── wave_form_part7.png
│   └── report_lint.txt
│
├── sync_fifo
│   ├── synth
│   │   ├── sync_fifo_netlist.v
│   │   ├── actual_dc_shell_out.png
│   │   ├── partial_zoomed_view.png
│   │   └── top_module_synth.png
│   ├── waveforms
│   │   ├── waveform_part1.png
│   │   ├── waveform_part2.png
│   │   └── waveform_part3.png
│   ├── lint_report.txt
│   ├── sync_fifo._rtlv
│   └── sync_fifo_tb.v
└── README.md
```

---

## 🔄 Difference Between Synchronous and Asynchronous FIFO

| Feature            | Synchronous FIFO        | Asynchronous FIFO                 |
| ------------------ | ----------------------- | --------------------------------- |
| Clock Domain       | Single clock            | Two independent clocks            |
| Complexity         | Simple                  | Complex                           |
| Pointer Handling   | Binary                  | Gray code                         |
| Synchronization    | Not required            | Required (2-flop synchronizer)    |
| Metastability Risk | No                      | Yes (handled via synchronization) |
| Performance        | Limited by single clock | Better flexibility across domains |
| Use Case           | Same clock systems      | Multi-clock systems (SoCs, CDC)   |

---

## 🧪 Verification Coverage

The design is verified using multiple scenarios:

* Reset validation
* Sequential write operations
* Sequential read operations
* FIFO full condition
* FIFO empty condition
* Simultaneous read and write
* Random stress testing

Waveforms are included to validate:

* Data ordering (FIFO behavior)
* Pointer progression
* Full/Empty flag correctness
* Synchronization delays (async FIFO)

---

## ⚠️ Challenges Faced During the Project

### 1. Clock Domain Crossing (CDC)

Handling data transfer between two clock domains required careful implementation of:

* Gray code pointers
* Double flip-flop synchronizers

Any mistake led to incorrect full/empty detection.

---

### 2. Synchronizer Width Bug

Initially, pointer synchronization lost the MSB due to incorrect register width, causing:

* Incorrect empty/full flags
* Data corruption

Fixing this required precise understanding of pointer size.

---

### 3. Testbench Timing Issues

Using non-blocking assignments (`<=`) in the testbench caused:

* Signals updating after clock edge
* FIFO not detecting write operations

Resolved by:

* Using blocking assignments (`=`)
* Driving signals at negative clock edge

---

### 4. Debugging with Waveforms

Understanding incorrect data alignment required:

* Careful cycle-by-cycle waveform inspection
* Matching address vs data behavior

---

### 5. Full/Empty Boundary Conditions

Edge cases such as:

* Writing when full
* Reading when empty

required precise control logic validation.

---

## 📈 Learning Outcomes

* Strong understanding of FIFO architectures
* Practical exposure to CDC issues and solutions
* Debugging timing-related bugs in simulation
* Writing synthesizable and modular RTL
* Understanding complete ASIC design flow

---

## ⭐ Future Improvements

* Add SystemVerilog assertions
* Implement coverage-driven verification
* Extend to UVM-based environment
* Perform formal verification
* Add timing analysis reports

---
