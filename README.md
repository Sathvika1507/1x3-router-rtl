# 1×3 Router – RTL Design & Verification

This project implements a 1×3 packet router using Verilog RTL.
It includes complete design modules, testbenches, simulation scripts, and waveform outputs.

---

## Project Overview

The router receives packets through one input port and routes them to one of three output ports based on the packet header.
It uses FIFO buffers, an FSM controller, register logic, and synchronizer blocks to manage packet flow and reliability.

---

## Block Diagram

![Router Diagram](router.png)

---

## Directory Structure

rtl-implementation-1x3-router/
│
├── rtl/
│ ├── router_top.v
│ ├── router_fsm.v
│ ├── router_fifo.v
│ ├── router_sync.v
│ └── router_register.v
│
├── tb/
│ ├── routertop_tb.v
│ ├── fifo_tb.v
│ ├── fsm_tb.v
│ ├── register_tb.v
│ └── sync_tb.v
│
├── sim/
│ ├── Makefile
│ ├── run_sync.sh
│ ├── run_uvm.sh
│ ├── build/
│ └── waves/
│
├── router.png
└── README.md


---

## Design Features

- 1×3 routing architecture  
- Header decoding and packet validation  
- FSM-based control unit  
- Output FIFO buffers  
- Register module for control/data handling  
- Synchronizer for metastability protection  
- Error detection (invalid header / parity error)

---

## How It Works

1. Header determines output FIFO (0,1,2).  
2. FSM controls loading, routing, and packet completion.  
3. Register module stores header, length, parity.  
4. FIFOs buffer each output channel.  
5. Synchronizer aligns signals across domains if needed.  
6. Router Top integrates all submodules.

---

## Simulation

### Using Makefile
cd sim
make

### Using Shell Script
./run_sync.sh

### View Waveform
gtkwave sim/waves/sync_tb.vcd


---

## Testbench Coverage

- FIFO write/read, overflow, underflow  
- FSM state transitions  
- Synchronizer signal stability  
- Register load and parity computation  
- Packet routing to correct FIFO  
- End-of-packet detection  

---

## Results

- Correct output FIFO selection based on header  
- Proper FSM sequencing for packet flow  
- Successful parity calculation and error detection  
- All modules tested individually and at top-level  
- Waveform verification using GTKWave  

---

## Tools Used

- Verilog HDL  
- Icarus Verilog / ModelSim  
- GTKWave  
- Makefile automation  
- Git version control  

---

## Author

**Sathvika**  
RTL Design & Verification Enthusiast
# 1x3-router-rtl
