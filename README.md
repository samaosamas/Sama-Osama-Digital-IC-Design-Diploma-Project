# Sama-Osama-Digital-IC-Design-Diploma-Project
# RTL to GDS Implementation of a Low Power Configurable Multi-Clock Digital System

This project was completed as the **final project** for my 3-month **Digital IC Design Diploma** (July–October 2025) under the supervision of **Eng. Ali El-Temsah**.

## 📘 Overview
A digital system capable of executing commands via UART to perform register file operations and ALU processing. Results are transmitted through an asynchronous FIFO to handle multiple clock domains.

## 🧩 Modules
- ALU  
- Register File  
- UART TX / RX  
- Synchronous & Asynchronous FIFO  
- Integer Clock Divider  
- Clock Gating & Synchronizers  
- Main Controller  

## 🧠 Design Flow
1. RTL design & verification using Verilog  
2. Testbench creation  
3. Synthesis using Design Compiler (TCL constraints included)  
4. DFT insertion & scan analysis  
5. Formal verification using Formality  
6. Physical implementation through ASIC flow  
7. Post-layout timing and functional verification  

## 📂 Repository Structure
- RTL -> Verilog Codes + Testbench Codes
- Synthesis -> syn logs + area, power, constraints and timing reports
- DFT -> dft log + dft reports
- Formality -> post-dft and post-syn formality logs + reports