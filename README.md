# SC16IS752-UART-SPI-Interface
# FPGA-Based Implementation of SC16IS752-Style Dual UART with SPI Slave Interface

<p align="center">
  <b>VLSI Design | RTL Design | FPGA Implementation | Verilog HDL</b>
</p>

## About the Project

This project focuses on the design, development, and FPGA implementation of an **SC16IS752-style Dual UART Controller with SPI Slave Interface** using Verilog HDL.

The design implements two independent UART communication channels integrated with an SPI slave interface, enabling serial communication expansion in FPGA-based embedded systems.

The project is targeted for the **Intel/Altera Cyclone IV E FPGA (EP4CE6E22C8N)** and developed using Quartus II Web Edition.

## Project Objectives

- Design a dual-channel UART controller using Verilog HDL.
- Implement an SPI slave interface for host communication.
- Develop independent UART transmitter and receiver modules.
- Integrate FIFO buffers for data storage and reliable communication.
- Implement and test the RTL design on a Cyclone IV E FPGA board.
- Understand FPGA-based digital system design and serial communication protocols.

## Key Features

- Dual independent UART channels.
- SPI slave communication interface.
- UART transmitter and receiver modules.
- FIFO-based data buffering.
- Modular RTL architecture.
- Synchronous reset and control logic.
- FPGA-based hardware implementation.

## RTL Modules

| Module | Description |
|---|---|
| `sc16is752.v` | Main SC16IS752-style controller |
| `sc16is752_channel.v` | UART channel logic |
| `sc16is752_spi_slave.v` | SPI slave interface |
| `sc16is752_spi_slave.v` | Baud rate generator |
| `uart_baud_gen.v` | SPI master logic |
| `uart_tx.v` | UART transmitter |
| `uart_rx.v` | UART receiver |
| `sync_fifo.v` | Synchronous FIFO |
| `direct_uart_top.v` | Top-level UART design |
| `host_ctrl.v` | Host control logic |
| `reset_sync.v` | Reset synchronization |
| `debounce.v` | Input debounce logic |
| `tb_direct_uart.v` | UART testbench |

## Tools & Technologies

- **HDL:** Verilog-2001
- **EDA Tool:** Intel Quartus II 13.0 SP1 Web Edition
- **FPGA Device:** Intel/Altera Cyclone IV E (EP4CE6E22C8N)
- **FPGA Programming:** USB-Blaster
- **Simulation:** Icarus Verilog / Verilator
- **Hardware:** FPGA Development Board

## FPGA Hardware Implementation

The RTL design was compiled and implemented on the Cyclone IV E FPGA development board using Quartus II Web Edition.

The FPGA was programmed using the USB-Blaster JTAG interface for hardware implementation and testing.

## Project Repository Structure

```text
SC16IS752-UART-SPI-Interface/
│
├── RTL/
│   ├── sc16is752.v
│   ├── sc16is752_channel.v
│   ├── sc16is752_spi_slave.v
│   ├── uart_baud_gen.v
│   ├── spi_master.v
│   ├── uart_tx.v
│   ├── uart_rx.v
│   ├── sync_fifo.v
│   ├── debounce.v
│   ├── reset_sync.v
│   ├── host_ctrl.v
│   └── direct_uart_top.v
│
├── Testbench/
│   └── tb_direct_uart.v
│
├── FPGA/
│   └── FPGA_tcl.tcl
│
├── Images/
│   └── Hardware.jpeg
│
└── README.md
```

## Hardware Setup

The project was implemented using:
- Cyclone IV E FPGA development board.
- USB-Blaster programmer.
- Computer with Quartus II Web Edition.

## Learning Outcomes

Through this project, I gained practical knowledge of:

- RTL Design using Verilog HDL.
- Digital Logic Design.
- UART and SPI communication protocols.
- FPGA synthesis and implementation.
- FIFO architecture and data buffering.
- Hardware programming and debugging.
- FPGA development using Quartus II.

## Future Scope

- Further optimization of RTL architecture.
- Extended verification using additional test cases.
- Timing and resource utilization optimization.
- Integration with embedded processors and SoC platforms.

## Author

**Vaishnavi Vikas Pawar**

Aspiring RTL Design Engineer | VLSI Enthusiast

**Technical Interests:** Verilog HDL, RTL Design, Digital Logic Design, FPGA Implementation and Semiconductor Technologies.

---

⭐ Thank you for visiting my project repository!
