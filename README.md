# AI Planning Logistics Delivery Routing
## Overview
My AI planning logistics/delivery routing project written in Planning Domain Definition Language (PDDL) for modelling trucks and aeroplanes, moving packages across connected locations. It includes numeric fuel and capacity constraints.

## Technical Specification
The easiest way to solve this plan is in the online [PDDL Editor](https://editor.planning.domains/). Load `domain.pddl` and `problem.pddl`, Solver > OPTIC: Optimising Preferences and Time-Dependent Costs > Plan. The OPTIC planner is used because it is a temporal planner for use in problems where plan cost is determined by preferences or time-dependent goal-collection costs such as this one. Alternatively if using most IDE PDDL plugins, select the `solver.planning.domains` planning as a service option, then run the planner via IDE and select OPTIC.

A local planner can also be used, the easiest way to obtain one is through the `unified-planning` Python package. OPTIC is not available as a planning engine, however a similar engine Tamer is available which uses weighted A* search and stops immediately once the goal is reached, meaning it might take a slightly longer detour or make an extra refuel stop if that path happens to be explored first. However, Tamer configured with `heuristic="hff"` (fast-forward heuristic) makes the search guidance similar to OPTIC.

Ensure [Python3.10 - Python3.13](https://www.python.org/about/) is installed, then can create a virtual environment with the unified planning engine and activate, then run via IDE or create a virtual environment by running this command a terminal, replacing the python version number with the one installed:
#### macOS/Linux/WSL
```bash
python3.13 -m venv .venv
```
Activate it:
```bash
source .venv/bin/activate
```
#### Windows
```bash
py -3.13 -m venv .venv
```
Activate it:
```bash
.venv/Scripts/Activate
```
#### Both
Install the tamer unified planning engine:
```bash
pip install -r requirements.txt
```
Then run the solver directly using the unified planning binary:
```bash
up oneshot-planning --pddl domain.pddl problem.pddl --engine tamer
```

## Libraries
* `unified_planning` (Planning API for modelling)

## Project Structure
```
ai-planning-logistics-delivery-routing/
├── .venv/                                  - Local Python virtual environment
├── .gitignore                              - Ignore virtual environment files
├── LICENSE                                 - GPL-3.0 licence
├── README.md                               - Documentation
├── problem.pddl                            - Logistics Delivery Routing sample problem file
├── domain.pddl                             - Logistics Delivery Routing domain file
└── requirements.txt                        - Python pip required project packages
```

# Author
`alexd-ev` (Alex Davidson)

Copyright Alex Davidson (c) 2026
