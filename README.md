# Autonomous Underwater Vehicle (AUV) Control System

### Model-Based Design | MATLAB | Simulink | Control Systems | Verification

## 1. Project Overview

This project focuses on the mathematical modeling, simulation, and control-system development of an Autonomous Underwater Vehicle (AUV) using MATLAB and Simulink.

The objective is to develop a simulation environment in which an underwater vehicle can track desired depth and heading commands using feedback control.

The project will progressively incorporate environmental disturbances, actuator constraints, sensor effects, and automated verification scenarios.

## 2. Project Objectives

- Develop simplified mathematical models of underwater vehicle dynamics.
- Design depth and heading control systems.
- Implement PID-based feedback controllers.
- Simulate vehicle response to reference commands.
- Investigate the effect of external disturbances.
- Evaluate control-system performance.
- Develop automated simulation and verification tests.

## 3. System Architecture

The initial system will contain two independent feedback-control loops:

**Depth Control Loop**
- Desired depth reference
- Depth controller
- Vertical actuator model
- Vertical vehicle dynamics
- Depth feedback

**Heading Control Loop**
- Desired heading reference
- Heading controller
- Yaw actuator model
- Heading dynamics
- Heading feedback

These loops will initially be developed and validated independently before integration.

## 4. Technologies

| Technology | Purpose |
|---|---|
| MATLAB | Mathematical modeling and analysis |
| Simulink | Dynamic system modeling and simulation |
| Git | Version control |
| GitHub | Source-code management and project documentation |

## 5. Development Roadmap

### Phase 1 — System Definition
- Define system objectives and requirements.
- Identify state variables, inputs and outputs.
- Establish engineering assumptions.
- Define the initial modeling scope.

### Phase 2 — Mathematical Modeling
- Develop simplified vertical dynamics.
- Develop simplified heading dynamics.
- Define model parameters and initial conditions.
- Validate the mathematical equations.

### Phase 3 — Simulink Implementation
- Implement vehicle dynamics.
- Develop depth and heading subsystems.
- Configure simulation parameters.
- Verify nominal system behavior.

### Phase 4 — Controller Development
- Implement PID controllers.
- Tune controller parameters.
- Evaluate tracking performance.

### Phase 5 — Disturbance and Robustness Analysis
- Introduce environmental disturbances.
- Investigate actuator saturation.
- Evaluate sensor noise effects.
- Compare system performance.

### Phase 6 — Verification and Documentation
- Develop test scenarios.
- Automate simulation tests.
- Analyze simulation results.
- Prepare technical reports and demonstrations.

## 6. Current Project Status

**Status: Initial setup and system definition**

The repository and project structure are being established. Mathematical modeling and simulation implementation are planned development activities.

## 7. Expected Deliverables

- Mathematical model and engineering assumptions
- MATLAB scripts
- Simulink models
- Controller implementation
- Simulation plots and performance metrics
- Test cases and verification reports
- Technical documentation
- Simulation demonstration

## 8. Project Scope and Limitations

The initial implementation will use simplified depth and heading dynamics. It is not intended to represent a fully validated six-degree-of-freedom underwater vehicle model.

Model complexity will be increased progressively as the initial subsystems are developed and verified.

---

**Author:** Anushka Taksande

**Project Type:** Independent Engineering Portfolio Project

**Primary Tools:** MATLAB and Simulink
