# High Speed Pipelined FIR Filter


## Project Overview
This project presents the design and implementation of a **High Speed Pipelined FIR (Finite Impulse Response) Filter** using Verilog HDL. FIR filters are widely used in digital signal processing applications such as **biomedical signal processing, communication systems, and audio filtering**.

The main objective of this work is to design a **high-performance hardware architecture** capable of real-time signal processing while maintaining efficient resource utilization.

---

## FIR Filter Basics

A **Finite Impulse Response (FIR) filter** produces an output that depends on the current input and a finite number of previous input samples.


The impulse response settles to zero after a finite number of samples, making FIR filters **stable and suitable for hardware implementation**.

---

## Advantages of FIR Filters
- Unconditional stability
- Exact linear phase response
- No feedback loops
- Preserves signal waveform and timing

These properties make FIR filters suitable for **ECG signal processing and biomedical applications**.

---

## System Architecture

The proposed FIR filter uses a **Direct Form architecture** with pipelining.

### Architecture Components

1. **Clock Division Unit**
   - Generates the sample enable signal.

2. **ECG Sample Memory**
   - Block ROM storing ECG input samples.

3. **FIR Processing Block**
   - 11-tap direct form FIR filter.

4. **Pipeline Registers**
   - Reduce critical path delay and improve throughput.

The architecture enables **parallel multiplication and accumulation operations**.

---

## Pipelining Technique

Pipelining improves the performance of the FIR filter by inserting registers between stages.

### Benefits
- Reduces critical path delay
- Increases maximum operating frequency
- Improves throughput
- Enables real-time processing

Pipeline registers allow the filter to operate at a **high system clock frequency** while processing samples at a lower rate.

---

## Design Parameters

| Parameter | Value |
|-----------|-------|
| System Clock | 50 MHz |
| Sampling Rate | 200 Hz |
| Filter Taps | 11 |
| Data Type | Fixed-Point |
| Architecture | Direct Form FIR |
| Implementation | Verilog HDL |

---

## ECG Signal Generation

The input ECG signal used for testing the filter was generated using **MATLAB**.

Characteristics:
- Sampling Frequency: **200 Hz**
- Realistic ECG waveform
- Stored in memory for hardware processing

---

## Simulation Results

### Behavioural Simulation
- The FIR filter output correctly follows the expected ECG waveform.
- Sample rate synchronization was verified.

### Post-Implementation Results
- Functional simulation validated correct operation.
- Timing simulation confirmed stable performance.

---

## Timing Analysis

Timing analysis results show that the design successfully meets timing requirements with a **clock frequency of 200 MHz**, ensuring reliable high-speed operation.

---

## Resource Utilization and Power

Synthesis results demonstrate:
- Efficient utilization of FPGA resources
- Proper DSP block usage
- Optimized hardware architecture

---

## Applications

This FIR filter architecture can be used in:

- ECG signal filtering
- Biomedical signal processing
- Communication receivers
- Audio signal processing
- Real-time DSP hardware systems

---

## Tools Used

- **Verilog HDL**
- **Xilinx Vivado**
- **MATLAB** (for ECG signal generation)
- **Simulation tools ( Vivado Simulator)**

---




## License
This project is intended for **academic and research purposes**.
