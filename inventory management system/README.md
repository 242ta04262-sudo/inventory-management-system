# Inventory Management System using Verilog

## 📦 Overview

This project implements a simple **Inventory Management System using Verilog HDL**.

The system manages the stock quantity of four different products. It supports adding stock, removing stock, and checking the current stock.

The project is designed to run in **Visual Studio Code** using **Icarus Verilog** and **GTKWave**.

## ✨ Features

* Add product stock
* Remove product stock
* Check current stock
* Supports 4 products
* Prevents stock from becoming negative
* Prevents stock from exceeding 15
* Reset functionality
* Testbench included
* VCD waveform generation

## 📁 Project Structure

```text
Inventory-Management-System/
│
├── inventory_management.v
├── inventory_management_tb.v
├── README.md
└── simulation/
    └── inventory_management.vcd
```

## 🛠️ Requirements

Install the following software:

1. Visual Studio Code
2. Icarus Verilog
3. GTKWave
4. Git

## 🧾 Product IDs

| Product ID | Product   |
| ---------- | --------- |
| `00`       | Product 0 |
| `01`       | Product 1 |
| `10`       | Product 2 |
| `11`       | Product 3 |

Each product can store a maximum stock quantity of **15 units**.

## ⚙️ Operations

| Operation    | Binary | Description                     |
| ------------ | ------ | ------------------------------- |
| No Operation | `00`   | No operation                    |
| Add Stock    | `01`   | Adds quantity to inventory      |
| Remove Stock | `10`   | Removes quantity from inventory |
| Check Stock  | `11`   | Displays current stock          |


