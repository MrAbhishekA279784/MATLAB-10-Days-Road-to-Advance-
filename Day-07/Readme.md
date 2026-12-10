# Day 07 – MATLAB Loops & Robotics Applications

## Overview

Day 07 focuses on MATLAB loop structures, including FOR loops, WHILE loops, and the implementation of DO-WHILE-like behaviour.

The session combines programming fundamentals with practical mechanical engineering and robotics applications, including robot arm trajectory generation, DC motor speed control, robot homing, and vehicle suspension analysis.

## Folder Structure

```text
Day-07/
│
├── ForLoop_OddSeries_Analysis.m
├── While_loop.m
├── ForLoop_RobotArm_Trajectory.m
├── WhileLoop_DCMotor_SpeedControl.m
├── DoWhileEquivalent_RobotHoming.m
└── ForLoop_QuarterCar_DampingSweep.m
```

## Projects & Topics

### 1. FOR Loop – Odd Series Analysis
**File:** `ForLoop_OddSeries_Analysis.m`

- Generating a numerical series using a FOR loop.
- Working with arrays.
- Calculating the sum of a series.
- Finding the maximum value.

### 2. WHILE Loop – Temperature Control
**File:** `While_loop.m`

- Understanding WHILE loop execution.
- Using conditional statements.
- Simulating step-by-step room temperature reduction.
- Stopping the loop when the target temperature threshold is reached.

### 3. Robotics – 2-Link Robot Arm Trajectory
**File:** `ForLoop_RobotArm_Trajectory.m`

- Two-link planar robot arm modeling.
- Forward kinematics.
- Joint angle variation.
- End-effector position calculation.
- Robot trajectory visualization.

### 4. Mechanical Engineering – DC Motor Speed Control
**File:** `WhileLoop_DCMotor_SpeedControl.m`

- DC motor mathematical modeling.
- PI controller implementation.
- Motor speed feedback.
- Current and voltage analysis.
- Speed response visualization.

### 5. Robotics – Robot Axis Homing
**File:** `DoWhileEquivalent_RobotHoming.m`

- Simulating robot linear-axis movement.
- Limit switch detection.
- Homing sequence implementation.
- WHILE TRUE and BREAK statements.
- Safety limit for homing cycles.

**Note:** MATLAB does not have a native DO-WHILE loop. This project demonstrates equivalent behaviour using a WHILE loop and BREAK statement.

### 6. Mechanical Engineering – Quarter-Car Suspension Analysis
**File:** `ForLoop_QuarterCar_DampingSweep.m`

- Quarter-car suspension modeling.
- Sprung and unsprung mass analysis.
- Suspension stiffness and damping.
- Numerical simulation using ODE45.
- Comparing different damping coefficients.
- RMS body acceleration analysis.

## Software Requirements

- MATLAB
- Base MATLAB functions and numerical solvers.

## Learning Outcomes

By completing Day 07, I practiced:

- Implementing FOR and WHILE loops.
- Understanding DO-WHILE-like loop behaviour.
- Applying loops to engineering problems.
- Calculating robot arm forward kinematics.
- Simulating DC motor speed control.
- Understanding robot homing operations.
- Analyzing vehicle suspension dynamics.

---

**Day 07 completed as part of my 10 Days MATLAB Learning Journey.**
