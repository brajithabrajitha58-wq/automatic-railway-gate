Automatic Railway Gate Control System
📌 Project Description
The Automatic Railway Gate Control System is a Verilog HDL project that automatically controls a railway crossing gate based on train detection.

The system uses two sensors:

train_in — detects an approaching train.
train_out — detects when the train has cleared the crossing.
A Finite State Machine (FSM) controls the gate and warning alarm.

🎯 Objectives
Detect an approaching train.
Automatically close the railway gate.
Activate an alarm while the gate is closing.
Keep the gate closed while the train is passing.
Automatically open the gate after the train leaves.
Demonstrate FSM design using Verilog HDL.
🏗️ Block Diagram
             +------------------+
             |   Train Sensor   |
             |    train_in      |
             +--------+---------+
                      |
                      v
              +---------------+
              |               |
              | Railway Gate  |
   Clock ---->|    FSM        |----> gate_open
   Reset ---->|  Controller   |----> gate_close
              |               |----> alarm
              +-------+-------+
                      ^
                      |
             +--------+---------+
             |   Train Sensor   |
             |    train_out     |
             +------------------+

🔄 FSM Operation
                 train_in
        +------------------------+
        |                        |
        v                        |
     +-------+              +----------+
     | IDLE  |              | CLOSING  |
     +---+---+              +----+-----+
         ^                       |
         |                       v
         |                   +-------+
         |                   |CLOSED |
         |                   +---+---+
         |                       |
         |                    train_out
         |                       |
         |                       v
         |                  +---------+
         +------------------| OPENING |
                            +---------+

State 1 — IDLE
The gate is open and there is no train at the crossing.

gate_open  = 1
gate_close = 0
alarm      = 0

State 2 — CLOSING
When an approaching train is detected, the gate closes and the warning alarm is activated.

gate_open  = 0
gate_close = 1
alarm      = 1

State 3 — CLOSED
The gate remains closed while the train is passing.

gate_open  = 0
gate_close = 0
alarm      = 0

State 4 — OPENING
When the train has cleared the crossing, the gate opens.

gate_open  = 1
gate_close = 0
alarm      = 0

📂 Project Files
automatic-railway-gate/
│
├── railway_gate.v
├── railway_gate_tb.v
└── README.md

File	Description
railway_gate.v	Main Verilog FSM controller
railway_gate_tb.v	Testbench for simulation
README.md	Project documentation

🔌 Inputs
Input	Width	Description
clk	1 bit	System clock
reset	1 bit	Active-high reset
train_in	1 bit	Train approaching sensor
train_out	1 bit	Train departure sensor

💡 Outputs
Output	Width	Description
gate_open	1 bit	Opens the railway gate
gate_close	1 bit	Closes the railway gate
alarm	1 bit	Warning alarm

🧪 Simulation
Using Icarus Verilog
Compile the design and testbench:

iverilog -o railway_gate_sim railway_gate.v railway_gate_tb.v

Run the simulation:

vvp railway_gate_sim

Expected Behavior
Initially:

train_in   = 0
train_out  = 0

gate_open  = 1
gate_close = 0
alarm      = 0

When the train approaches:

train_in   = 1

gate_open  = 0
gate_close = 1
alarm      = 1

When the train has cleared the crossing:

train_out  = 1

gate_open  = 1
gate_close = 0
alarm      = 0

📊 Expected Simulation Sequence
+---------+----------+-----------+-----------+------------+-------+
| Time    | train_in | train_out | gate_open | gate_close | alarm |
+---------+----------+-----------+-----------+------------+-------+
| Initial |    0     |     0     |     1     |     0      |   0   |
| Arrival |    1     |     0     |     0     |     1      |   1   |
| Closed  |    0     |     0     |     0     |     0      |   0   |
| Leaving |    0     |     1     |     1     |     0      |   0   |
+---------+----------+-----------+-----------+------------+-------+

🛠️ Tools Required
The project can be simulated using:

Icarus Verilog
ModelSim
QuestaSim
Xilinx Vivado
Intel Quartus
EDA Playground
🎓 Learning Outcomes
This project helps demonstrate:

Verilog HDL programming
Sequential and combinational logic
Finite State Machine design
Testbench development
Digital system simulation
FPGA-based control-system concepts
⚠️ Safety Disclaimer
This project is intended only for educational and simulation purposes. It must not be connected directly to real railway infrastructure. Real railway crossing equipment requires certified fail-safe designs, redundant sensing, fault detection, emergency operation, and compliance with applicable railway safety standards.

